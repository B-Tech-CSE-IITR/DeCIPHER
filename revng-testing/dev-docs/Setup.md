# Chapter 3: Methodology and Experimental Setup

## 3.1 Overview

This chapter describes the complete methodology used to evaluate the
correctness of the rev.ng binary lifting framework.  The central idea is
**symbolic equivalence checking**: given a source program and the binary
produced from it, we verify that the LLVM IR lifted by rev.ng from that binary
is behaviourally identical to the compiler's own ground-truth IR, for all
possible inputs, using KLEE as the symbolic execution engine.

The entire process is automated in a five-stage pipeline, orchestrated by a
Python framework (`run.py` / `scripts/`), and executed for each test case
independently.  The pipeline is designed to be deterministic, reproducible,
and language-agnostic (C, C++, Go, Rust sources are all supported).

---

## 3.2 Pipeline Architecture

The pipeline consists of five sequential steps.  Each step produces named
artefacts that are consumed by the next step.  All artefacts follow a uniform
naming scheme:

```text
<NN>-<step>.<description>.<ext>
```

where `NN` is the two-digit step index (01–05), making the artefacts
self-documenting and trivially sortable in the file system.

```text
Source (.c / .cc)
     │
     ▼
[Step 1: Compile]       ──── 01-compile.source.bc   (ground-truth LLVM bitcode)
     │                       01-compile.source.ll   (human-readable IR)
     │                       <test-binary>           (ELF executable)
     ▼
[Step 2: Objdump]       ──── 02-objdump.disassembly.txt
     │
     ▼
[Step 3: Rev.ng]        ──── 03-revng.model.yml      (segment/function model)
     │                       03-revng.cleanup-ir.bc  (lifted LLVM bitcode)
     │                       03-revng.cleanup-ir.ll  (human-readable lifted IR)
     │                       03-revng.recompilable-archive/
     │                       03-revng.emit-c-archive/
     ▼
[Step 4: LLVM Analysis] ──── 04-llvm.instnamer.ll    (named-instruction IR)
     │                       04-llvm.mem2reg.bc       (SSA-promoted bitcode)
     │                       04-llvm.cfg/summary.json (pass results)
     ▼
[Step 5: KLEE]          ──── 05-klee.stubs.c         (libc / revng stubs)
                              05-klee.stubs.bc
                              05-klee.wrapper.c        (comparison harness)
                              05-klee.wrapper.bc
                              05-klee.orig-renamed.bc  (main → main_orig)
                              05-klee.revng-renamed.bc (revng entry → main_revng)
                              05-klee.revng-aux.bc     (aggregate-type helpers)
                              05-klee.linked.bc        (merged module)
                              05-klee.output/          (KLEE test cases)
```

---

## 3.3 Step 1 — Compilation (Ground-Truth IR Generation)

The compiler is invoked **twice** for each source file:

1. **Native binary** (`-O0`, no bitcode flags): the ELF binary that will be
   lifted by rev.ng.  Optimisation is deliberately kept at `-O0` so that the
   resulting binary retains maximum structural fidelity to the source, making
   the lifting task representative of real-world use without excessive
   optimisation-induced obfuscation.

2. **LLVM bitcode** (`-O0 -emit-llvm -c`): the ground-truth intermediate
   representation directly from the compiler front-end.  This bitcode is the
   reference that the lifted IR must match.

For C sources the compiler is `clang`; for C++ it is `clang++`.  Both use the
same LLVM 16 toolchain as KLEE, ensuring a consistent IR dialect throughout the
pipeline.

```bash
# native binary
clang -O0 test.c -o test

# ground-truth bitcode
clang -O0 -emit-llvm -c test.c -o 01-compile.source.bc

# human-readable IR (for debugging)
llvm-dis 01-compile.source.bc -o 01-compile.source.ll
```

The three artefacts — binary, bitcode, and IR text — are stored under the
output directory mirroring the tests/ folder hierarchy, so results from every
run are fully self-contained and auditable.

---

## 3.4 Step 2 — Object Dump

`objdump -M intel -D <binary>` is invoked to produce a full disassembly of the
ELF binary.  This artefact is purely informational; it allows a human reviewer
to cross-reference assembly-level behaviour with what rev.ng lifted, and is
particularly useful when diagnosing unexpected KLEE memory errors.

---

## 3.5 Step 3 — Rev.ng Lifting

This is the central step that this project evaluates.  The rev.ng framework
processes the ELF binary in three sub-phases:

### 3.5.1 Initial Auto-Analysis

```bash
revng analyze --resume <resume-dir> revng-initial-auto-analysis <binary> -o model.yml
```

Rev.ng performs static analysis of the binary: it disassembles instructions,
recovers the control-flow graph, identifies function boundaries, analyses
calling conventions, and builds a structured YAML model (`03-revng.model.yml`).
The model records every ELF segment (start address, file offset, size,
read/write/execute flags), every recovered function, and the ABI prototype
for each.

The `--resume` flag points to a persistent resume directory.  Rev.ng caches
its analysis state there, so incremental re-runs avoid re-analysing portions
of the binary that have not changed.

### 3.5.2 Cleanup-IR Artefact

```bash
revng artifact --resume <resume-dir> cleanup-ir <binary> -o cleanup-ir.bc.zstd
zstd -d cleanup-ir.bc.zstd -o 03-revng.cleanup-ir.bc
llvm-dis 03-revng.cleanup-ir.bc -o 03-revng.cleanup-ir.ll
```

The `cleanup-ir` artefact is the primary output of rev.ng: LLVM bitcode
representing the entire binary in lifted form.  This IR is the subject of all
downstream analysis.  Key characteristics of this IR:

- **One LLVM function per binary function.**  Each lifted function is named
  `"local_0xADDR:Code_x86_64"` where `ADDR` is the function's entry address.
- **Segment references (`segmentRef.N`).**  Binary segments are accessed
  through special intrinsic functions that return a pointer to the raw segment
  bytes embedded in the analysis.  These are backed by `!revng.unique_id`
  metadata that encodes the segment's virtual address.
- **Dynamic call wrappers (`dynamic_foo`).**  Calls to external library
  functions (`printf`, `malloc`, etc.) are lifted to `dynamic_foo(i64, ...)`
  wrappers that pass the arguments as raw 64-bit integers, reflecting the
  ABI-recovered register values.
- **Aggregate return types.**  Multi-value returns (e.g., functions returning
  two 64-bit values) use packed LLVM struct types `<{ i64, i64 }>` that are
  not directly expressible in C.

The output is compressed with zstd; the pipeline decompresses it before further
processing.

### 3.5.3 Supplementary Artefacts

Two additional artefacts are extracted for inspection:

- **`emit-recompilable-archive`**: a tar archive containing the IR in a form
  that can be directly recompiled with Clang, useful for manual
  experimentation.
- **`emit-c`**: a tar archive containing a C representation of the lifted
  binary, useful for human-readable review of what rev.ng recovered.

---

## 3.6 Step 4 — LLVM IR Verification and Analysis

Before the equivalence check, the lifted IR is subjected to a series of LLVM
analysis passes.  This step serves two purposes: (i) it acts as a
**gate** — if the lifted IR is malformed, subsequent steps would produce
misleading results; (ii) it collects structural metrics about the lifted code.

### 3.6.1 Passes Executed

All passes are run via `opt` from the LLVM 16 toolchain:

| Pass invocation | Purpose |
| --- | --- |
| `opt -passes=verify` | Basic bitcode well-formedness (type consistency, dominance, SSA form) |
| `opt -passes=verify<domtree>` | Dominator tree structural integrity |
| `opt -passes=verify<loops>` | Loop information consistency |
| `opt -passes=verify<scalar-evolution>` | Scalar evolution analysis consistency |
| `opt -passes=instnamer` | Assign names to all anonymous `%N` instructions (improves IR readability) |
| `opt -passes=mem2reg` | Promote `alloca`/`load`/`store` patterns to SSA φ-functions |

The verification passes (`verify`, `verify<domtree>`, `verify<loops>`,
`verify<scalar-evolution>`) are explicitly **not** the same as standard
optimisation passes.  They are analysis-only, read the IR without modifying it,
and abort with a precise error message if an invariant is violated.

Running both `verify<domtree>` and `verify<loops>` validates the structural
integrity of the lifted control flow graph beyond what the basic IR verifier
checks.  This is particularly valuable for rev.ng output, which may contain
unusual control flow patterns (indirect jumps, tail calls, exception handling
stubs) that could corrupt loop nest information even when the basic IR is
well-formed.

`verify<scalar-evolution>` checks that the SCEV analysis, which underlies most
loop optimisations, can be constructed consistently for the lifted IR.  A
failure here indicates that the lifted code contains induction variable patterns
that the analyser cannot reconcile — a signal of potential lift-quality issues
even if the IR verifier passes.

The pass pipeline is configurable via the environment variable
`REVNG_LLVM_CHECK_PASSES` and defaults to
`"verify<domtree>,verify<loops>,verify<scalar-evolution>"`.

### 3.6.2 Metrics Collection

After the verification passes, the step counts:

- **Function count**: number of `define` lines in the lifted IR, corresponding
  to the number of functions recovered from the binary.
- **Instruction estimate**: number of SSA-value–producing instructions
  (matching `%N = ...`).

These counts, along with the pass list and artefact paths, are written to
`04-llvm.cfg/summary.json` for each test case.

---

## 3.7 Step 5 — KLEE Equivalence Check

This is the most complex and most important step.  It uses symbolic execution
to prove — for all possible inputs within a bounded scope — that the
rev.ng-lifted IR produces the same outputs and return values as the
compiler-generated ground-truth IR.

The step is itself divided into five sub-phases.

### 3.7.1 Symbol Renaming

Both bitcode modules define a `main` function, but they must be linked into a
single LLVM module.  Symbol renaming resolves this conflict.

**Renaming the original `main`:** the ground-truth bitcode
(`01-compile.source.bc`) is disassembled, and a textual substitution renames
every occurrence of `@main(` to `@main_orig(`.

```python
ir = ir.replace("@main(", f"@main_orig(")
```

**Renaming the rev.ng entry point:** the rev.ng IR does not expose a function
called `main`.  Instead, it exposes a function called (e.g.)
`"local_0x401140:Code_x86_64"`, which is passed as the first argument to
`__libc_start_main`.  A regular expression locates this symbol:

```python
pattern = re.compile(
    r"""call\s+\w+\s+@(?:dynamic_)?__libc_start_main\s*\(
        \s*[^@]*@"(local[^"]+)"
    """, re.DOTALL | re.VERBOSE)
```

Every occurrence of `@"local_0x...:Code_x86_64"` in the lifted IR is then
renamed to `@main_revng`.

### 3.7.2 Segment Reference Stubs

Rev.ng represents binary segments as functions that return a pointer to the
segment's raw bytes:

```llvm
declare !revng.unique_id !42 i64 @segmentRef.3()
```

Each such function must be defined (not merely declared) in the KLEE
environment.  The stubs generator:

1. Parses `03-revng.model.yml` to build a map from virtual address → `{StartOffset, FileSize, VirtualSize, IsExecutable, IsReadable}`.
2. Scans `03-revng.cleanup-ir.ll` for metadata nodes that associate a
   `segmentRef.N` declaration with its segment's virtual address via
   `!revng.unique_id`.
3. For each match, reads the corresponding raw bytes from the ELF binary at
   the recorded file offset, zero-pads to the virtual size, and emits a C
   static byte array.

```c
/* Executable segment — read-only */
static const unsigned char _segblob_segmentRef_dot_3[]
    __attribute__((aligned(64))) = { 0x7f, 0x45, 0x4c, 0x46, ... };
uint64_t _segref_impl_segmentRef_dot_3(void)
    __asm__("segmentRef.3");
uint64_t _segref_impl_segmentRef_dot_3(void) {
    return (uint64_t)(uintptr_t)_segblob_segmentRef_dot_3;
}

/* Writable data segment — non-const so revng can store globals */
static unsigned char _segblob_segmentRef_dot_5[]
    __attribute__((aligned(64))) = { 0x00, 0x00, ... };
uint64_t _segref_impl_segmentRef_dot_5(void)
    __asm__("segmentRef.5");
...
```

The `__asm__("segmentRef.3")` attribute causes Clang to emit the LLVM
function with the exact quoted name `@"segmentRef.3"` in the bitcode,
satisfying the symbol reference from the lifted IR after `llvm-link`.

**Const qualification**: executable segments are marked `const` so KLEE
enforces read-only access.  Data segments are mutable so that revng-generated
code can store runtime global-variable values into them.

### 3.7.3 Aggregate-Type Auxiliary IR

Two rev.ng intrinsic functions use packed LLVM struct return types that cannot
be expressed in C:

- `struct_initializer` — constructs a `<{ i64, i64 }>` or `<{ i64, i64, i64 }>` aggregate.
- `OpaqueExtractvalue` — extracts a field from such an aggregate by index.

These are provided as hand-written LLVM IR in the `_REVNG_AUX_IR` constant
and assembled directly with `llvm-as`:

```llvm
define <{ i64, i64 }> @struct_initializer(i64 %a, i64 %b) {
  %r  = insertvalue <{ i64, i64 }> undef, i64 %a, 0
  %r2 = insertvalue <{ i64, i64 }> %r,    i64 %b, 1
  ret <{ i64, i64 }> %r2
}

define i64 @OpaqueExtractvalue(<{ i64, i64 }> %s, i64 %idx) {
  %v0   = extractvalue <{ i64, i64 }> %s, 0
  %v1   = extractvalue <{ i64, i64 }> %s, 1
  %cond = icmp eq i64 %idx, 0
  %res  = select i1 %cond, i64 %v0, i64 %v1
  ret i64 %res
}
```

### 3.7.4 The libc / System-Call Stub Library

All external library functions (`printf`, `malloc`, `scanf`, `strlen`, etc.)
must be stubbed because KLEE cannot call actual glibc functions — it would
break symbolic reasoning and cause external-call failures.

The stub library (`05-klee.stubs.c`) provides **two variants** of each
function:

- **ISO C signature** (e.g., `int printf(const char *fmt, ...)`): used by the
  original bitcode, which calls standard library functions with normal types.
- **`dynamic_` prefix, uint64_t arguments** (e.g.,
  `uint64_t dynamic_printf(uint64_t fmt, ...)`): used by the rev.ng-lifted
  bitcode, which represents all function arguments as raw 64-bit integers
  reflecting ABI register values.

The remainder of this section details the engineering decisions made for each
functional group.

#### 3.7.4.1 Output Capture

All output-producing functions write to a shared in-memory capture buffer
instead of to stdout.  The buffer is phase-indexed:

```c
char g_out[2][65536];   /* g_out[0] = orig, g_out[1] = revng */
int  g_out_len[2];
int  g_phase = 0;       /* set by wrapper before calling each version */

static void _capture(const char *s, int n) {
    int avail = 65536 - g_out_len[g_phase] - 1;
    if (n > avail) n = avail;
    char *dst = g_out[g_phase] + g_out_len[g_phase];
    for (int i = 0; i < n; i++) dst[i] = s[i];
    g_out_len[g_phase] += n;
}
```

After both phases complete, the wrapper compares `g_out[0]` and `g_out[1]`
byte-by-byte and calls `klee_abort()` on any mismatch.

#### 3.7.4.2 Printf — Handling the Variadic ABI Gap

**Problem.** Rev.ng's ABI recovery for variadic functions only recovers the
first argument (the format string pointer in `rdi`).  The variadic arguments
(`rsi`, `rdx`, etc.) are not forwarded:

```llvm
; rev.ng lifts printf("result = %d\n", x) as:
declare i32 @dynamic_printf(i64) #1
call i32 @dynamic_printf(i64 %format_str_ptr)
```

If the original's `printf` were to fully format the string (substituting
`%d` → `42`), it would capture `"result = 42\n"`, while the rev.ng side would
capture `"result = %d\n"` — a guaranteed mismatch for every test that uses
format specifiers, regardless of whether the decompiled logic is correct.

**Fix.** Both the original-side `printf` and the rev.ng-side `dynamic_printf`
are made to capture the **format string verbatim**, without argument
substitution:

```c
/* Original side */
int printf(const char *fmt, ...) {
    if (!fmt) return 0;
    int n = 0; while (fmt[n]) n++;
    _capture(fmt, n); return n;
}

/* Rev.ng side */
uint64_t dynamic_printf(uint64_t fmt, ...) {
    if (!fmt) return 0;
    const char *s = (const char*)(uintptr_t)fmt;
    int n = 0; while (s[n]) n++;
    _capture(s, n); return (uint64_t)n;
}
```

With this design, the equivalence check verifies that both versions call
`printf` with the **same format strings** in the **same order**, and that both
versions produce the **same return value**.  The actual computed values
substituted into format specifiers are not verifiable with this approach — that
limitation is documented as a decompiler-side ABI recovery gap (see
`DECOMPILER_ISSUES.md`).

The same treatment is applied to `fprintf`, `vprintf`, and `vfprintf`.

#### 3.7.4.3 Scanf — Symbolic Input Propagation

Programs that read input via `scanf` need to receive a **shared symbolic value**
on both sides so that KLEE can explore all branches driven by the input.
The wrapper declares a global `g_klee_scanf_int` and makes it symbolic:

```c
/* wrapper */
klee_make_symbolic(&g_klee_scanf_int, sizeof(g_klee_scanf_int), "scanf_input");
```

The original-side stub reads from this global:

```c
int __isoc23_scanf(const char *fmt, ...) {
    va_list ap; va_start(ap, fmt);
    int *ptr = va_arg(ap, int *); va_end(ap);
    if (ptr) *ptr = g_klee_scanf_int;
    return 1;
}
```

For the rev.ng side, `dynamic___isoc23_scanf` uses `va_arg` to attempt to
recover the destination pointer if rev.ng passes it:

```c
int dynamic___isoc23_scanf(uint64_t fmt, ...) {
    va_list ap; va_start(ap, fmt);
    uint64_t ptr = va_arg(ap, uint64_t); va_end(ap);
    if (ptr) *(int*)(uintptr_t)ptr = g_klee_scanf_int;
    return 1;
}
```

#### 3.7.4.4 Dynamic Memory Allocation — Per-Phase Heap

**Problem.** A single shared bump allocator would cause phase 0 and phase 1 to
receive different pointer addresses for equivalent allocations (phase 1 starts
at whatever offset phase 0 left off), potentially causing divergent behaviour
in programs that embed pointer values in their output.

**Fix.** Two separate 4 MB arenas are maintained, one per phase:

```c
static unsigned char dynamic_heap[2][4 << 20];
static uint64_t dynamic_heap_offset[2];

uint64_t dynamic_malloc(uint64_t size) {
    if (size == 0) size = 1;
    int ph = (g_phase & 1);
    uint64_t start = _align_up(dynamic_heap_offset[ph], 16);
    if (start + size > sizeof(dynamic_heap[0])) return 0;
    dynamic_heap_offset[ph] = start + size;
    return (uint64_t)(uintptr_t)&dynamic_heap[ph][start];
}
```

Both phases start allocating from offset 0 in their respective arenas, so
equivalent `malloc(n)` calls return the same relative offset within each arena.

The standard `malloc`/`calloc`/`realloc`/`free` wrappers (used by the original
bitcode) and the `dynamic_malloc`/`dynamic_calloc`/etc. variants (used by the
rev.ng bitcode) all route through this same function.

#### 3.7.4.5 String Duplication

The original stubs returned `NULL` from `strdup` and `strndup`.  This is
correct in the sense that it signals allocation failure, but it causes
symmetric null-pointer dereferences rather than allowing programs that use
`strdup` to execute meaningfully.  Both functions were implemented using the
per-phase bump allocator:

```c
char *strdup(const char *s) {
    if (!s) return (char *)0;
    uint64_t n = _slen(s) + 1;
    char *d = (char *)(uintptr_t)dynamic_malloc(n);
    if (d) { uint64_t i; for (i = 0; i < n; i++) d[i] = s[i]; }
    return d;
}
```

`dynamic_strdup` delegates to the C-side `strdup` above.

#### 3.7.4.6 String, Memory, and ctype Functions

All standard string functions (`strlen`, `strcmp`, `strncmp`, `strchr`,
`strrchr`, `strcpy`, `strncpy`, `strcat`, `strncat`, `strstr`, `strnlen`),
memory functions (`memset`, `memcpy`, `memmove`, `memcmp`, `memchr`), and
ctype functions (`isdigit`, `isalpha`, `isspace`, `toupper`, `tolower`, etc.)
are implemented as concrete C functions inside the stubs.

This is an intentional design decision: KLEE performs better when common
library functions have **concrete (non-intrinsic) implementations**.  If these
functions were called as external symbols, KLEE would need to model their
effects abstractly, which is both imprecise and slow.  Concrete implementations
allow KLEE to symbolically execute through the actual logic.

#### 3.7.4.7 File I/O and System Calls

All file I/O functions (`fopen`, `fclose`, `fread`, `fwrite`, `read`, `write`,
`open`, `close`, etc.) are stubbed to return failure values (`-1`, `NULL`, `0`)
without performing any actual I/O.  This is correct for equivalence testing
purposes: both the original and the rev.ng versions see the same I/O failures,
so the check still holds for programs that gracefully handle I/O errors.

For `write` to stdout/stderr (file descriptors 1 and 2), the call is routed
through `_capture` so that terminal output is preserved for comparison:

```c
int64_t write(int fd, const void *buf, uint64_t n) {
    if ((fd==1||fd==2) && buf && n)
        _capture((const char*)buf, (int)n);
    return (int64_t)n;
}
```

#### 3.7.4.8 Exit and Abort

```c
void exit(int c)  { klee_silent_exit(c); }
void abort(void)  { klee_abort(); }
```

`klee_silent_exit` terminates the current KLEE path without generating an
error report.  `klee_abort()` terminates the path and records it as an
error — the same mechanism used by the equivalence check wrapper when a
mismatch is detected.

#### 3.7.4.9 Switch-Case Jump Tables

Switch statements in x86-64 binaries are typically compiled to **indirect jump
tables** stored in the read-only data segment.  Rev.ng accesses these tables
through `segmentRef.N` calls.  Because the segment stubs embed the actual
binary bytes, the jump table contents are correctly available to the lifted IR
at KLEE time — no special handling is required for switch cases beyond the
general segment-stub mechanism described in §3.7.2.

This was a critical design decision: an earlier stub implementation returned 0
(a null pointer) from all `segmentRef` calls, which caused immediate memory
errors when the lifted code dereferenced the jump table pointer.  Embedding
the real binary bytes resolved this class of failure entirely.

### 3.7.5 The Comparison Wrapper

The wrapper (`WRAPPER_SOURCE_2`) is the KLEE entry point.  It creates symbolic
inputs, runs both program versions, and asserts equivalence:

```c
int main() {
    /* Symbolic input for scanf-based programs */
    klee_make_symbolic(&g_klee_scanf_int, sizeof(g_klee_scanf_int),
                       "scanf_input");

    /* Symbolic command-line argument (up to 8 bytes, null-terminated) */
    int argc = 2;
    char arg1[MAX_LEN];
    klee_make_symbolic(arg1, MAX_LEN, "arg1");
    arg1[MAX_LEN - 1] = 0;

    char *argv[] = { "prog", arg1, NULL };

    /* Phase 0: original */
    g_phase = 0;
    int r1 = main_orig(argc, argv);

    /* Phase 1: rev.ng-lifted */
    g_phase = 1;
    int r2 = (int) main_revng((uint64_t)argc, (uint64_t)(uintptr_t)argv);

    /* Equivalence assertions */
    if (r1 != r2)                    klee_abort(); /* return value mismatch */
    if (g_out_len[0] != g_out_len[1]) klee_abort(); /* output length mismatch */
    for (int i = 0; i < g_out_len[0]; i++)
        if (g_out[0][i] != g_out[1][i]) klee_abort(); /* output byte mismatch */

    return 0;
}
```

When KLEE finds a path on which `klee_abort()` is reached, it records a
`testNNNNNN.abort.err` file in the KLEE output directory.  The pipeline
treats any such file as a test failure.

### 3.7.6 Module Linking and KLEE Execution

The five bitcode modules are merged into a single linked module:

```bash
llvm-link  05-klee.orig-renamed.bc   \   # original (main → main_orig)
           05-klee.revng-renamed.bc  \   # lifted  (entry → main_revng)
           05-klee.wrapper.bc        \   # comparison harness
           05-klee.stubs.bc          \   # libc / revng stubs
           05-klee.revng-aux.bc      \   # aggregate-type helpers
           -o 05-klee.linked.bc
```

KLEE is then invoked on the merged module:

```bash
klee --exit-on-error          \   # stop on first error (abort/ptr/div-zero)
     --max-time=60            \   # 60-second wall-clock timeout per test
     --max-memory=2048        \   # 2 GB memory cap
     --max-forks=500          \   # bound symbolic branching
     --output-dir=05-klee.output  \
     05-klee.linked.bc
```

A test is marked **PASS** if KLEE completes without generating any `*.err`
files.  A test is marked **FAIL** if any error file is produced or if any
pipeline step exits with a non-zero code.

---

## 3.8 Test Execution Framework

The runner (`run.py`) discovers test cases by walking the `tests/` directory
tree and collecting source files.  Tests are executed in parallel using a
`ProcessPoolExecutor`; each worker process is fully isolated (separate Python
interpreter, separate file system artefacts).  The number of workers is
configurable via `-j N` and defaults to `os.cpu_count()`.

Each test produces a self-contained `analysis.md` log capturing every command
run, every output produced, and the final PASS/FAIL verdict.  A top-level
`output/report-latest.md` aggregates all verdicts into a structured tree view.

The pipeline supports four operating modes:

| Mode | Input | Description |
| --- | --- | --- |
| `source` | `.c` / `.cc` / `.go` / `.rs` | Full five-step pipeline from source |
| `prebuilt` | ELF + `.bc` | Skip compilation, use provided bitcode as ground truth |
| `binary` | ELF only | Steps 2–4 only (no KLEE, no ground truth) |
| `source-ir-only` | `.c` / `.cc` | Steps 1–4 only (compile + rev.ng + LLVM, no KLEE) |

---

## 3.9 Known Limitations

### 3.9.1 Variadic Function ABI

Rev.ng recovers variadic function arguments incompletely.  `printf` and
`fprintf` only receive the format string; all format arguments are lost at the
lifting level.  As a consequence, the equivalence check for output can only
assert that both versions call `printf` with the same format strings in the
same order — not that the computed values substituted into those format strings
are identical.

### 3.9.2 Floating-Point and SSE Instructions

Rev.ng translates some SSE instructions (e.g., `CVTSS2SD`, `CVTSI2SS`) by
emitting QEMU CPU-helper calls (`helper_cvtss2sd_wrapper`, etc.).  These
helpers take the entire CPU register file as explicit pointer arguments
(hundreds of `i64` and `ptr` parameters) and are not stubbable in the KLEE
environment.  Programs whose lifted IR contains such helper calls will fail at
the KLEE step with a "failed external call" error.

### 3.9.3 Global Variable Write-Back

Rev.ng models mutable global variables as offsets within the raw segment data
returned by `segmentRef.N`.  The segment blobs are embedded in the stubs as
static arrays initialised from the ELF binary's on-disk bytes.  Writes to
these arrays are visible within a single KLEE path, but the initial state is
always reset to the binary's compile-time values at the start of each path
exploration.  Programs that depend on persistent cross-invocation global state
are not accurately modelled.

### 3.9.4 C++ STL / libstdc++

Programs using C++ STL types (`std::vector`, `std::cout`, etc.) depend on
template instantiations and libstdc++ internals that interact with the C
runtime in complex ways.  These programs exercise code paths in the revng-lifted
IR that call unresolved libstdc++ symbols, and are currently expected to fail
at the KLEE linking or execution step.
