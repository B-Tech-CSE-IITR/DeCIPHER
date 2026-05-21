#!/usr/bin/env python3
"""
translate_stubs.py — DeCHIPHER Stub Translator  v4

Two-pass line-by-line transformer for revng-lifted LLVM IR (.ll) files.
Bridges the semantic gap between revng's flat i64 memory model and standard
libc typed signatures, enabling SVF and custom taint tracers to:
  • recognise heap sources/sinks (malloc/free family)      — CWE-401
  • recognise file/resource sources/sinks (fopen/popen/…) — CWE-401 / CWE-78
  • recognise taint I/O sources (fgets/getenv/fscanf)     — CWE-78
  • recognise command execution sinks (system/popen)      — CWE-78
  • recognise format-string sinks (printf/fprintf/snprintf) — CWE-134
  • rename spatial memory stubs (memcpy/memmove/strcpy/   — CWE-121/122/126/124
    strncpy/strcat/strncat/memset)                          (negative control)

─────────────────────────────────────────────────────────────────────────────
Stub Specification Table
─────────────────────────────────────────────────────────────────────────────
Each entry: stub_suffix → (target_name, [arg_kinds], return_kind)
  arg_kind  'p' = pointer (i64 → inttoptr → ptr)
            'i' = integer passthrough (i32/i64 kept as-is)
  ret_kind  'p' = pointer (call returns ptr → ptrtoint to restore i64)
            'i' = integer (i32/i64, no cast needed)
            'v' = void
─────────────────────────────────────────────────────────────────────────────
Pass 1 — inject standard libc declarations before the first define/declare.
Pass 2 — line-by-line, data-driven SSA-safe register splitting.

For ptr-returning stubs (ret_kind='p'):
  %R = call i64 @dynamic_X(…) TRAIL
  →
  [%_Xp_N = inttoptr i64 %Ai to ptr    — for each 'p' arg]
  %_hp_N  = call ptr @X(<typed-args…>) TRAIL
  %R      = ptrtoint ptr %_hp_N to i64

For void/int-returning stubs with ptr args:
  [%R = ] call <rettype> @dynamic_X(i64 %A0, …) TRAIL
  →
  [%_Xp_N = inttoptr i64 %A0 to ptr]
  [%R = ] call <rettype> @X(<typed-args…>) TRAIL

SSA safety: all fresh registers use the prefix %_hp_/%_Xp_/%_fp_ with a
global counter — structurally impossible in revng's numeric-only IR output.
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

# ─────────────────────────────────────────────────────────────────────────────
#  Stub specification table
# ─────────────────────────────────────────────────────────────────────────────
#  key  = suffix after "dynamic_"
#  val  = (target_libc_name, [arg_kinds], return_kind)
#         arg_kind: 'p' = pointer (i64→ptr),  'i' = integer (passthrough)
#         ret_kind: 'p' = pointer (ptr→i64),  'i' = integer,  'v' = void
STUBS: dict[str, tuple[str, list[str], str]] = {
    # ── Heap allocation / deallocation (CWE-401) ──────────────────────────
    "malloc":  ("malloc",  ["i"],           "p"),
    "calloc":  ("calloc",  ["i", "i"],      "p"),
    "realloc": ("realloc", ["p", "i"],      "p"),   # first arg is old ptr
    "free":    ("free",    ["p"],           "v"),

    # ── File I/O (resource safety + taint source) ─────────────────────────
    "fopen":   ("fopen",   ["p", "p"],      "p"),
    "fclose":  ("fclose",  ["p"],           "i"),
    "fgets":   ("fgets",   ["p", "i", "p"], "p"),   # (buf, n, stream) → ptr
    "fread":   ("fread",   ["p", "i", "i", "p"], "i"),
    "fscanf":  ("fscanf",  ["p", "p"],      "i"),   # simplified: (stream, fmt)

    # ── Command execution (taint sinks + resource) ────────────────────────
    "system":  ("system",  ["p"],           "i"),
    "popen":   ("popen",   ["p", "p"],      "p"),
    "pclose":  ("pclose",  ["p"],           "i"),

    # ── Environment / network (taint sources) ─────────────────────────────
    "getenv":  ("getenv",  ["p"],           "p"),

    # ── Format-string sinks (CWE-134) ─────────────────────────────────────
    # revng lifts printf as: declare i32 @dynamic_printf(i64) #6
    # (only the format-string ptr is visible; variadic args are not modelled)
    "printf":   ("printf",   ["p"],              "i"),
    "fprintf":  ("fprintf",  ["p", "p"],         "i"),   # (stream, fmt)
    "snprintf": ("snprintf", ["p", "i", "p"],    "i"),   # (dst, n, fmt)
    "vprintf":  ("vprintf",  ["p", "p"],         "i"),   # (fmt, va_list)
    "vfprintf": ("vfprintf", ["p", "p", "p"],    "i"),   # (stream, fmt, va)
    "sprintf":  ("sprintf",  ["p", "p"],         "i"),   # (dst, fmt)
}

# Functions for which we do a SIMPLE NAME-ONLY rename (no type transformation).
# Reasons vary:
#   • struct-return ABI (<{i64,i64}> return) makes type-safe transform unsafe
#   • zero-argument encoding (revng erased operands — CWE-121 negative control)
#     The rename exposes the call to downstream tools but CANNOT restore args.
SIMPLE_RENAME: dict[str, str] = {
    "recv":    "recv",
    # ── exec* family (CWE-78 sinks; variadic ABI = simple rename only) ──────
    "execl":   "execl",
    "execle":  "execle",
    "execlp":  "execlp",
    "execv":   "execv",
    "execve":  "execve",
    "execvp":  "execvp",
    # ── Spatial memory functions (CWE-121/122/126/124 negative control) ─────
    # revng encodes spatial memory ops as: declare void @dynamic_memcpy() —
    # NO ARGS. Renaming correctly identifies the function but the operand
    # erasure means no spatial-safety tool can reason about buffer sizes.
    # This is the architectural limitation documented in our negative control.
    "memcpy":   "memcpy",
    "memmove":  "memmove",
    # strcpy/strncpy/strcat/strncat/memset use struct-return ABI in revng;
    # name-only rename preserves identification without lying about types.
    "strcpy":   "strcpy",
    "strncpy":  "strncpy",
    "strcat":   "strcat",
    "strncat":  "strncat",
    "memset":   "memset",
}

# ─────────────────────────────────────────────────────────────────────────────
#  Standard libc declarations to inject (LLVM 16 opaque-pointer style)
# ─────────────────────────────────────────────────────────────────────────────
_LIBC_DECLS = """\
; --- standard libc declarations injected by translate_stubs.py v4 ---
; Heap
declare ptr @malloc(i64)
declare ptr @calloc(i64, i64)
declare ptr @realloc(ptr, i64)
declare void @free(ptr)
; File I/O
declare ptr @fopen(ptr, ptr)
declare i32 @fclose(ptr)
declare ptr @fgets(ptr, i32, ptr)
declare i32 @fread(ptr, i64, i64, ptr)
declare ptr @popen(ptr, ptr)
declare i32 @pclose(ptr)
; Command execution
declare i32 @system(ptr)
; Environment
declare ptr @getenv(ptr)
; Format-string sinks (CWE-134)
declare i32 @printf(ptr, ...)
declare i32 @fprintf(ptr, ptr, ...)
declare i32 @snprintf(ptr, i64, ptr, ...)
declare i32 @vprintf(ptr, ptr)
declare i32 @vfprintf(ptr, ptr, ptr)
declare i32 @sprintf(ptr, ptr, ...)
"""

# ─────────────────────────────────────────────────────────────────────────────
#  Compiled patterns
# ─────────────────────────────────────────────────────────────────────────────
# Match a declare line for any dynamic stub we know about
_DECL_DYNAMIC_RE = re.compile(
    r'^\s*declare\b.*?@dynamic_(' + '|'.join(re.escape(k) for k in list(STUBS) + list(SIMPLE_RENAME)) + r')\b'
)

# Generic call matcher — captures:
#   g1  indent
#   g2  %R (may be None for void returns)
#   g3  R without %
#   g4  revng return type (i64, i32, void, …)
#   g5  stub suffix (the word after "dynamic_")
#   g6  raw argument list string
#   g7  trailing attributes + metadata
_CALL_RE = re.compile(
    r'^(\s*)'
    r'(?:(%([\w."]+))\s*=\s*)?'
    r'call\s+'
    r'((?:<[^>]*>|\S+))\s+'   # return type: handles "<{ i64, i64 }>" and plain tokens
    r'@dynamic_(' + '|'.join(re.escape(k) for k in list(STUBS) + list(SIMPLE_RENAME)) + r')'
    r'\(([^)]*)\)'
    r'(.*)\s*$'
)

# Individual argument token pattern (matches "i64 %name", "i32 %name", etc.)
_ARG_TOKEN_RE = re.compile(r'(\S+)\s+(%([\w."]+))')

# ─────────────────────────────────────────────────────────────────────────────
#  Counter
# ─────────────────────────────────────────────────────────────────────────────
class _Counter:
    def __init__(self) -> None:
        self._n = 0
    def next(self) -> int:
        self._n += 1
        return self._n


# ─────────────────────────────────────────────────────────────────────────────
#  Pass 1
# ─────────────────────────────────────────────────────────────────────────────
def _pass1_inject_decls(lines: list[str]) -> list[str]:
    if 'translate_stubs.py v4' in '\n'.join(lines[:60]) or \
       'declare ptr @malloc(i64)' in '\n'.join(lines[:60]):
        return lines
    insert_at = 0
    for i, line in enumerate(lines):
        s = line.strip()
        if s.startswith('declare') or s.startswith('define'):
            insert_at = i
            break
    injected = _LIBC_DECLS.splitlines(keepends=True)
    return lines[:insert_at] + injected + lines[insert_at:]


# ─────────────────────────────────────────────────────────────────────────────
#  Pass 2 — per-line transform
# ─────────────────────────────────────────────────────────────────────────────
def _transform_line(line: str, ctr: _Counter) -> tuple[list[str], str | None]:
    """
    Returns (output_lines, matched_stub_name | None).
    """
    # ── declare lines ─────────────────────────────────────────────────────────
    if _DECL_DYNAMIC_RE.match(line):
        m = re.search(r'@dynamic_(\w+)', line)
        if not m:
            return [line], None
        stub_name = m.group(1)
        if stub_name in SIMPLE_RENAME:
            # Preserve-and-rename: the ABI encoding is non-standard (struct return /
            # zero args) so we rename the declaration to match the renamed call site.
            renamed = line.replace(f'@dynamic_{stub_name}', f'@{SIMPLE_RENAME[stub_name]}', 1)
            return [renamed], stub_name
        # For stubs in STUBS table, remove the revng-specific declaration —
        # the injected standard libc declaration replaces it.
        return [f'; [translate_stubs v4] removed @dynamic_{stub_name} (replaced by libc decl)\n'], stub_name

    # ── call lines ───────────────────────────────────────────────────────────
    m = _CALL_RE.match(line)
    if not m:
        return [line], None

    ind        = m.group(1)           # leading whitespace
    res_full   = m.group(2)           # "%R" or None
    res_name   = m.group(3)           # "R" or None
    ret_type   = m.group(4)           # "i64", "i32", "void", …
    stub       = m.group(5)           # stub suffix
    args_raw   = m.group(6)           # raw arg list
    trail      = m.group(7)           # " #11, !dbg !N, …"

    n = ctr.next()

    # ── simple name-only rename (e.g., recv) ─────────────────────────────────
    if stub in SIMPLE_RENAME:
        target = SIMPLE_RENAME[stub]
        new_line = line.replace(f'@dynamic_{stub}', f'@{target}', 1)
        return [new_line], stub

    spec = STUBS.get(stub)
    if spec is None:
        return [line], None

    target, arg_kinds, ret_kind = spec

    # Parse arguments into tokens [(type_str, reg_str), ...]
    arg_tokens = _ARG_TOKEN_RE.findall(args_raw)

    output: list[str] = []

    # ── emit inttoptr for each 'p' arg ───────────────────────────────────────
    typed_args: list[str] = []
    for idx, (arg_type, arg_reg_full, arg_reg) in enumerate(arg_tokens):
        kind = arg_kinds[idx] if idx < len(arg_kinds) else 'i'
        if kind == 'p':
            tmp = f'%_p{idx}_{n}'
            output.append(f'{ind}{tmp} = inttoptr i64 %{arg_reg} to ptr\n')
            typed_args.append(f'ptr {tmp}')
        else:
            # passthrough — keep original type
            typed_args.append(f'{arg_type} %{arg_reg}')

    # ── emit the transformed call ─────────────────────────────────────────────
    args_str = ', '.join(typed_args)

    if ret_kind == 'p':
        # Ptr-returning stub: call returns ptr, then ptrtoint to restore i64 result
        hp = f'%_hp_{n}'
        output.append(f'{ind}{hp} = call ptr @{target}({args_str}){trail}\n')
        if res_full:
            output.append(f'{ind}{res_full} = ptrtoint ptr {hp} to i64\n')
    elif ret_kind == 'v':
        # Void: just the renamed call
        output.append(f'{ind}call void @{target}({args_str}){trail}\n')
    else:
        # Integer return (i32, etc.) — keep type, just rename
        if res_full:
            output.append(f'{ind}{res_full} = call {ret_type} @{target}({args_str}){trail}\n')
        else:
            output.append(f'{ind}call {ret_type} @{target}({args_str}){trail}\n')

    return output, stub


# ─────────────────────────────────────────────────────────────────────────────
#  Top-level translate
# ─────────────────────────────────────────────────────────────────────────────
def translate(ir_text: str) -> tuple[str, dict[str, int]]:
    lines = ir_text.splitlines(keepends=True)
    lines = _pass1_inject_decls(lines)

    ctr = _Counter()
    counts: dict[str, int] = {}
    output: list[str] = []

    for line in lines:
        transformed, stub = _transform_line(line, ctr)
        if stub:
            stub_base = stub.replace('dynamic_', '')
            counts[stub_base] = counts.get(stub_base, 0) + 1
        output.extend(transformed)

    return ''.join(output), counts


# ─────────────────────────────────────────────────────────────────────────────
#  CLI
# ─────────────────────────────────────────────────────────────────────────────
DECIPHER_ROOT = Path(__file__).parent.parent
_LLVM_AS_16 = DECIPHER_ROOT / "llvm/llvm16/build/bin/llvm-as"
_LLVM_AS_15 = '/usr/bin/llvm-as-15'


def _find_llvm_as() -> str | None:
    import shutil
    for c in [_LLVM_AS_16, _LLVM_AS_15, 'llvm-as']:
        if Path(c).exists() or shutil.which(c):
            return c
    return None


def main() -> None:
    p = argparse.ArgumentParser(
        description='Translate DeCHIPHER revng memory/IO/exec/format stubs to libc in LLVM IR (v4).'
    )
    p.add_argument('input', help='Input .ll (revng lifted IR)')
    p.add_argument('-o', '--output', help='Output .ll (default: <stem>_translated.ll)')
    p.add_argument('--dry-run', action='store_true')
    p.add_argument('--validate', action='store_true',
                   help='Run llvm-as on output to validate (auto-detected)')
    p.add_argument('--llvm-as', default=None)
    args = p.parse_args()

    in_path = Path(args.input)
    if not in_path.exists():
        print(f'ERROR: {in_path}', file=sys.stderr); sys.exit(1)

    ir_text = in_path.read_text(encoding='utf-8', errors='replace')
    translated, counts = translate(ir_text)

    print(f'[translate_stubs v4] Input : {in_path}')
    if counts:
        # Group into categories
        heap    = {k: v for k, v in counts.items() if k in ('malloc','calloc','realloc','free')}
        fileio  = {k: v for k, v in counts.items() if k in ('fopen','fclose','fgets','fread','fscanf','popen','pclose')}
        exec_s  = {k: v for k, v in counts.items() if k in ('system',)}
        env_s   = {k: v for k, v in counts.items() if k in ('getenv','recv')}
        fmt_s   = {k: v for k, v in counts.items() if k in ('printf','fprintf','snprintf','vprintf','vfprintf','sprintf')}
        spatial = {k: v for k, v in counts.items() if k in ('memcpy','memmove','strcpy','strncpy','strcat','strncat','memset')}
        _classified = set(heap) | set(fileio) | set(exec_s) | set(env_s) | set(fmt_s) | set(spatial)
        other   = {k: v for k, v in counts.items() if k not in _classified}
        if heap:   print(f'  Heap stubs   : {heap}')
        if fileio: print(f'  File I/O     : {fileio}')
        if exec_s: print(f'  Exec sinks   : {exec_s}')
        if fmt_s:  print(f'  Format sinks : {fmt_s}')
        if spatial:print(f'  Spatial mem  : {spatial}')
        if env_s:  print(f'  Env/net src  : {env_s}')
        if other:  print(f'  Other        : {other}')
        print(f'  Total transforms: {sum(counts.values())}')
    else:
        print('  no stub transformations applied')

    if args.dry_run:
        print('[translate_stubs v3] Dry-run: no output written.'); return

    out_path = Path(args.output) if args.output else \
        in_path.with_name(in_path.stem + '_translated' + in_path.suffix)
    out_path.write_text(translated, encoding='utf-8')
    print(f'[translate_stubs v4] Output: {out_path}')

    # Validate (non-fatal for CWE-121 where spatial erasure produces invalid sigs)
    llvm_as = args.llvm_as or _find_llvm_as()
    if llvm_as:
        dev_null = out_path.with_suffix('.val.bc')
        result = subprocess.run(
            [llvm_as, str(out_path), '-o', str(dev_null)],
            capture_output=True, text=True,
        )
        if result.returncode == 0:
            print('[translate_stubs v4] llvm-as validation: PASS ✓')
            dev_null.unlink(missing_ok=True)
        else:
            print('[translate_stubs v4] llvm-as validation: FAIL ✗ (expected for CWE-121 operand erasure)')
            # Exit 2 signals validation failure without being a script error
            sys.exit(2)
    else:
        print('[translate_stubs v4] llvm-as not found — skipping validation')


if __name__ == '__main__':
    main()
