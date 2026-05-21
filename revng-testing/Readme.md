# Rev.ng Equivalence-Checking Test Pipeline

An automated framework for testing the correctness of [rev.ng](https://rev.ng/) decompilation by compiling source programs, decompiling the resulting binaries with rev.ng, and using [KLEE](https://klee.github.io/) symbolic execution to verify that the original and decompiled versions are semantically equivalent.

---

## Table of Contents

- [Overview](#overview)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Usage](#usage)
  - [Running a Single Test](#running-a-single-test)
  - [Running All Tests](#running-all-tests)
  - [Cleaning Artifacts](#cleaning-artifacts)
  - [CLI Reference](#cli-reference)
- [Configuration](#configuration)
  - [LLVM Toolchain](#llvm-toolchain)
  - [Language Defaults](#language-defaults)
  - [Modes](#modes)
- [Pipeline Steps](#pipeline-steps)
- [Analysis Results & Artifacts](#analysis-results--artifacts)
  - [Artifact Naming Convention](#artifact-naming-convention)
  - [Per-Test Artifacts](#per-test-artifacts)
  - [Where to Find Results](#where-to-find-results)
  - [Verdict Reports](#verdict-reports)
- [Adding a New Test](#adding-a-new-test)
- [Adding a New Language](#adding-a-new-language)
- [Project Structure](#project-structure)

---

## Overview

The pipeline performs the following high-level workflow for each test case:

1. **Compile** *(source/source-ir-only modes)* — compile the source into a native binary and LLVM bitcode.
2. **Objdump** *(source/binary modes)* — disassemble the binary for reference.
3. **Rev.ng** — decompile the binary back to LLVM IR using rev.ng.
4. **LLVM analysis** — verify, name, and optimise the IR (instnamer, mem2reg).
5. **KLEE** *(source mode only)* — symbolically check that the original `main` and the rev.ng-recovered `main` produce identical outputs for all inputs.

If KLEE finds **no** divergence the test **passes**; if it triggers an abort the test **fails**, indicating a semantic difference introduced by decompilation.

---

## Prerequisites

| Tool | Purpose |
|------|---------|
| **LLVM 16** (clang, llvm-link, llvm-dis, llvm-as, opt) | Compilation, bitcode manipulation |
| **rev.ng** | Binary-to-IR decompilation |
| **KLEE** | Symbolic execution for equivalence checking |
| **zstd** | Decompressing rev.ng bitcode artifacts |
| **objdump** | Disassembly (usually comes with binutils) |
| **Python ≥ 3.10** | Running the test harness |

The LLVM toolchain and KLEE header paths are configured in `scripts/config.py` (see [Configuration](#configuration)).

---

## Quick Start

```bash
# Run all tests under tests/ using all available CPU cores in parallel
python run.py

# Run a single test
python run.py --test tests/1_Our_TestCases/1_ALU-Operations/integral.c

# Verbose output (show per-step logs in terminal)
python run.py --test tests/1_Our_TestCases/1_ALU-Operations/integral.c -v
```

If you want the pipeline to build rev.ng from the sibling checkout first and
then run the tests with that freshly built binary on `PATH`, use:

```bash
./run-with-built-revng.sh --test tests/1_Our_TestCases/1_ALU-Operations/integral.c
```

Override `REVNG_ROOT` or `REVNG_BUILD_DIR` if your revng checkout or build tree
live somewhere else.

---

## Usage

### Running a Single Test

```bash
python run.py --test <path-to-test>
```

The `--test` argument accepts several formats:

| Format | Example |
|--------|---------|
| Relative to `tests/` | `--test 1_Our_TestCases/1_ALU-Operations/integral.c` |
| Relative path | `--test ./tests/1_Our_TestCases/1_ALU-Operations/integral.c` |
| Absolute path | `--test /full/path/to/integral.c` |
| Group folder | `--test ./tests/1_Our_TestCases/2_Memory-Access` |

### Running All Tests

```bash
# Run everything under tests/ (auto-discovers all source files)
python run.py

# Run a specific group/subfolder
python run.py --test tests/1_Our_TestCases/2_Memory-Access
```

### Parallel Execution

```bash
# Use 4 parallel workers
python run.py -j 4

# Default is os.cpu_count() workers
python run.py
```

### Cleaning Artifacts

```bash
# Clean all generated artifacts (does not run the pipeline)
python run.py --clean

# Clean a single test
python run.py --test tests/1_Our_TestCases/1_ALU-Operations/integral.c --clean
```

### CLI Reference

```
python run.py [OPTIONS]

Options:
  --test TEST         Test case source file or group folder (default: ./tests)
  --output DIR, -o    Output root directory (default: ./output)
  --mode MODE         Pipeline mode: auto | source | source-ir-only | binary
                      (default: auto)
  --lang LANG         Source language: c | cpp | go | rust | auto
                      (default: auto-detect from extension)
  --compiler CC       Compiler override (default: per-language default)
  --opt LEVEL         Optimisation level override (default: per-language default)
  --clean             Remove all artifacts instead of running the pipeline
  --dry-run           Print steps that would run, without executing them
  -j N                Number of parallel test workers (default: os.cpu_count())
  -v, --verbose       Show full per-step output in the terminal
```

---

## Configuration

All configuration lives in `scripts/config.py`.

### LLVM Toolchain

```python
LLVM_ROOT    = Path("/home/decompiler/klee-workspace/llvm-project-16/build/bin")
KLEE_HEADERS = Path("/home/decompiler/klee-workspace/klee/include")
```

These paths must point to your local LLVM 16 build and KLEE installation. The following tools are resolved from `LLVM_ROOT`:

| Variable | Tool |
|----------|------|
| `CLANG` | `clang` — C/C++ compiler |
| `LLVM_LINK` | `llvm-link` — bitcode linker |
| `LLVM_DIS` | `llvm-dis` — bitcode disassembler (`.bc` → `.ll`) |
| `LLVM_AS` | `llvm-as` — IR assembler (`.ll` → `.bc`) |
| `OPT` | `opt` — LLVM optimiser and analysis passes |

### Language Defaults

Each source file extension maps to a default compiler and optimisation level:

| Extension | Language | Default Compiler | Default Optimisation |
|-----------|----------|------------------|----------------------|
| `.c` | C | `clang` | `O0` |
| `.cpp`, `.cc` | C++ | `clang++` | `O0` |
| `.go` | Go | `go` | `default` |
| `.rs` | Rust | `rustc` | `debug` |

These can be overridden per-run with `--compiler` and `--opt`.

### Modes

| Mode | Steps | Description |
|------|-------|-------------|
| **`source`** | Compile → Objdump → Rev.ng → LLVM Analysis → KLEE | Full pipeline with equivalence checking. Used when the test directory contains a recognised source file. |
| **`source-ir-only`** | Compile → Rev.ng → LLVM Analysis | Compile and lift, but skip objdump and KLEE equivalence check. |
| **`binary`** | Objdump → Rev.ng → LLVM Analysis | Lift and analyse a pre-built binary. Compilation and KLEE are skipped. |
| **`auto`** *(default)* | — | Selects `source` if a source file is found in the test directory, otherwise `binary`. |

---

## Pipeline Steps

### Step 1 — Compile *(source and source-ir-only modes)*

Compiles the source file into:
- A **native ELF binary** (used by rev.ng and objdump).
- **LLVM bitcode** (`.bc`) and **LLVM IR** (`.ll`) for equivalence checking with KLEE.

Supported languages: C, C++, Go, Rust.

### Step 2 — Objdump *(source and binary modes)*

Runs `objdump -M intel -D` on the binary to produce a full disassembly listing for reference.

### Step 3 — Rev.ng Analysis

1. Runs `revng analyze` (initial auto-analysis) on the binary, producing a **model** (`.yml`).
2. Extracts the **cleanup-ir** artifact — the decompiled LLVM bitcode.
3. Decompresses (`.bc.zstd` → `.bc`) and disassembles (`.bc` → `.ll`).
4. Generates a **recompilable archive** (`.tar.gz`) containing C source produced by rev.ng and extracts it.

### Step 4 — LLVM Analysis

Runs LLVM `opt` passes on the original source bitcode:
- **verify** — checks bitcode validity.
- **instnamer** — names anonymous instructions for readability.
- **mem2reg** — promotes memory references to SSA registers.

### Step 5 — KLEE Equivalence Check *(source mode only)*

1. **Rename** `main` in the original bitcode to `main_orig`.
2. **Rename** the rev.ng-recovered main function to `main_revng`.
3. **Generate stubs** for external functions (printf, libc helpers, etc.).
4. **Generate a wrapper** that creates symbolic inputs, calls both `main_orig` and `main_revng`, and calls `klee_abort()` if the return values differ.
5. **Link** all bitcode modules together.
6. **Run KLEE** with `--exit-on-error` — if KLEE terminates without error, the two implementations are equivalent for all explored paths.

---

## Analysis Results & Artifacts

All artifacts are written under the `output/` directory, mirroring the `tests/` directory structure.

### Artifact Naming Convention

Every generated file follows the pattern:

```
<NN>-<step>.<description>.<ext>
```

| Component | Description |
|-----------|-------------|
| `NN` | Two-digit step number (`01`–`05`) for sorting |
| `step` | Pipeline step name (`compile`, `objdump`, `revng`, `llvm`, `klee`) |
| `description` | What the artifact contains (e.g. `source`, `cleanup-ir`, `mem2reg`) |
| `ext` | Standard file extension (`.bc`, `.ll`, `.c`, `.yml`, …) |

### Per-Test Artifacts

Artifact locations depend on the mode:

| Mode | Artifact directory |
|------|--------------------|
| `source` / `source-ir-only` | `output/<category>/<test_name>/` |
| `binary` | `output/<category>/<test_name>/analysis/` |

For example, a source-mode test for `integral.c` stored under `tests/1_Our_TestCases/1_ALU-Operations/` produces artifacts in:

```
output/1_Our_TestCases/1_ALU-Operations/integral/
```

| File | Step | Description |
|------|------|-------------|
| `01-compile.source.bc` | Compile | LLVM bitcode of the original source |
| `01-compile.source.ll` | Compile | LLVM IR (human-readable) of the original source |
| `<test_name>` | Compile | Native ELF binary |
| `02-objdump.disassembly.txt` | Objdump | Full disassembly listing (Intel syntax) |
| `03-revng.model.yml` | Rev.ng | Rev.ng analysis model |
| `03-revng.<name>-resume/` | Rev.ng | Rev.ng resume directory (cached analysis state) |
| `03-revng.cleanup-ir.bc.zstd` | Rev.ng | Compressed decompiled bitcode |
| `03-revng.cleanup-ir.bc` | Rev.ng | Decompiled bitcode |
| `03-revng.cleanup-ir.ll` | Rev.ng | Decompiled IR (human-readable) |
| `03-revng.recompilable-archive.tar.gz` | Rev.ng | Rev.ng recompilable C source archive |
| `03-revng.recompilable-archive/` | Rev.ng | Extracted recompilable C source from rev.ng |
| `04-llvm.instnamer.ll` | LLVM | Named-instruction IR |
| `04-llvm.mem2reg.bc` | LLVM | SSA-promoted bitcode |
| `05-klee.orig-renamed.bc/.ll` | KLEE | Original bitcode with `main` → `main_orig` |
| `05-klee.revng-renamed.bc/.ll` | KLEE | Rev.ng bitcode with main → `main_revng` |
| `05-klee.stubs.c/.bc` | KLEE | Stub implementations for external functions |
| `05-klee.wrapper.c/.bc` | KLEE | KLEE harness that checks equivalence |
| `05-klee.linked.bc` | KLEE | Final linked bitcode fed to KLEE |
| `05-klee.output/` | KLEE | KLEE output directory (test cases, stats) |
| `analysis.md` | Pipeline | Detailed Markdown log of the entire pipeline run |

### Where to Find Results

| What you're looking for | Where to look |
|-------------------------|---------------|
| **Detailed per-test log** | `output/<category>/<test_name>/analysis.md` |
| **Original source IR** | `output/<category>/<test_name>/01-compile.source.ll` |
| **Decompiled IR** | `output/<category>/<test_name>/03-revng.cleanup-ir.ll` |
| **Disassembly** | `output/<category>/<test_name>/02-objdump.disassembly.txt` |
| **Rev.ng recovered C code** | `output/<category>/<test_name>/03-revng.recompilable-archive/` |
| **KLEE output / counterexamples** | `output/<category>/<test_name>/05-klee.output/` |
| **Batch verdict report** | `output/report-latest.md` |

### Verdict Reports

When running multiple tests, a verdict report is written to `output/report-latest.md` in Markdown format showing:

- A tree view of all tests grouped by directory, with pass/fail status.
- Summary statistics (total, passed, failed, elapsed time).
- Links to each test's `analysis.md` for detailed logs.

Example excerpt:

```
## 📂 tests  ❌  (4/8 passed)

- 📂 1_Our_TestCases  ❌  (4/8)
  - 📂 0_Primitive  ✅  (2/2)
    - 🧪 variable — ✅ PASS
    - 🧪 cpp_variable — ✅ PASS
  - 📂 1_ALU-Operations  ❌  (1/2)
    - 🧪 floating — ❌ FAIL
    - 🧪 integral — ✅ PASS
```

---

## Adding a New Test

1. Create a directory under `tests/` with your test name:
   ```
   tests/my_category/my_test/
   ```
2. Place a single source file inside (e.g. `my_test.c`, `my_test.cc`, `my_test.go`, `my_test.rs`).
3. Run:
   ```bash
   python run.py --test tests/my_category/my_test/my_test.c
   ```

The framework auto-detects the language from the file extension, selects the appropriate compiler, and runs the full pipeline. Results appear under `output/my_category/my_test/`.

For **binary-only** tests (no source available), place a pre-compiled ELF binary named the same as the directory (e.g. `tests/binaries/my_bin/my_bin`) and use `--mode binary`. The pipeline will skip compilation and KLEE, running only objdump → rev.ng → LLVM analysis. Results appear under `output/binaries/my_bin/analysis/`.

---

## Adding a New Language

1. Create `scripts/steps/compile/<lang>.py` with `compile(cfg)` and `clean(cfg)` functions.
2. Register it in the `COMPILE_RECIPES` dict in `scripts/steps/compile/__init__.py`.
3. Add the file extension mapping to `LANGUAGE_DEFAULTS` in `scripts/config.py`.

---

## Project Structure

```
revng-testing/
├── run.py                          # Entry point
├── Readme.md
├── scripts/
│   ├── config.py                   # Toolchain paths, language defaults, TestConfig
│   ├── pipeline.py                 # Step base class and pipeline runner
│   ├── utils.py                    # Subprocess wrappers, logging, filesystem helpers
│   ├── tui.py                      # Rich TUI progress display for parallel runs
│   ├── results/
│   │   └── verdict_tree.py         # Verdict tree rendering for batch reports
│   └── steps/
│       ├── __init__.py             # MODE_STEPS mapping (source / source-ir-only / binary)
│       ├── objdump.py              # Step 2: disassembly
│       ├── revng.py                # Step 3: rev.ng decompilation
│       ├── llvm.py                 # Step 4: LLVM analysis passes
│       ├── klee.py                 # Step 5: KLEE equivalence checking
│       └── compile/
│           ├── __init__.py         # CompileStep dispatcher
│           ├── c.py                # C compile recipe
│           ├── cpp.py              # C++ compile recipe
│           ├── go.py               # Go compile recipe
│           ├── rust.py             # Rust compile recipe
│           └── helpers.py          # Shared compile helpers
├── tests/
│   └── 1_Our_TestCases/            # Test case source files
│       ├── 0_Primitive/
│       ├── 1_ALU-Operations/
│       └── ...
└── output/
    ├── report-latest.md            # Latest batch verdict report
    └── 1_Our_TestCases/            # Mirrors tests/ structure; holds all artifacts
        ├── 0_Primitive/
        ├── 1_ALU-Operations/
        └── ...
```
