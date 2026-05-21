#!/usr/bin/env python3
"""
spatial_checker.py — Spatial Memory Safety Structure Checker (CWE-121 Negative Control)

Measures whether an LLVM IR file retains *spatial structure* — the typed pointer
objects and explicit size information that static-analysis tools need to detect
stack/heap buffer overflows.

Two complementary metrics are reported:

  1. Typed-Alloca Score
     Count of `alloca [N x i8]` instructions (i.e., stack arrays with explicit
     element count N).  In source-compiled IR these represent the named stack
     buffers; in revng-lifted IR they are replaced by flat `alloca i8, i64 N`
     or disappear entirely into the flat i64 address space.

  2. Spatial-Op Visibility Score
     For each call to a spatial-memory function (memcpy, memmove, strcpy, etc.),
     count how many call sites have ≥1 visible pointer-typed argument.
     - Source IR: memcpy(ptr dest, ptr src, i64 n) — ALL three args visible → SCORE 1
     - Lifted  IR: `call void @dynamic_memcpy()` — ZERO args → SCORE 0

The combination of these two scores directly measures revng's spatial-memory
erasure, serving as the empirical negative-control proof for the thesis.

Usage:
  python3 spatial_checker.py <input.ll>  [--json] [--verbose]
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

# Spatial-memory functions of interest
SPATIAL_OPS: frozenset[str] = frozenset({
    # Standard libc names (post-translation)
    "memcpy", "memmove", "strcpy", "strncpy", "memset", "bcopy",
    # revng dynamic variants (pre-translation)
    "dynamic_memcpy", "dynamic_memmove", "dynamic_strcpy", "dynamic_memset",
})

# LLVM intrinsic prefix patterns (source-compiled IR uses these)
SPATIAL_INTRINSIC_RE = re.compile(
    r'\bcall\s+.*?@(llvm\.(?:memcpy|memmove|memset)\.[^(]+)\s*\(([^)]*)\)'
)

# Pattern: typed alloca [N x i8]  (source-compiled arrays)
_TYPED_ALLOCA_RE = re.compile(r'\balloca\s+\[(\d+)\s+x\s+i8\]')

# Pattern: call to any spatial-memory function
_FN_CAP   = r'@(?:"([^"]+)"|([\w.]+))'
_CALL_RE  = re.compile(r'\bcall\s+.*?' + _FN_CAP + r'\s*\(([^)]*)\)')
_DEF_RE   = re.compile(r'^define\s+.*?' + _FN_CAP + r'\s*\(')
_END_RE   = re.compile(r'^\}')

# Pointer argument pattern: ptr %, ptr align N %, i8* %, etc.
_PTR_ARG_RE = re.compile(r'\b(?:ptr(?:\s+align\s+\d+)?|i8\*|i64\*)\s+%')


def _fn(m: re.Match, g1: int = 1, g2: int = 2) -> str:
    return (m.group(g1) or m.group(g2) or "").strip('"')


def analyse(ir_text: str) -> dict:
    """
    Returns a dict with:
      typed_alloca_count   : int
      spatial_ops          : list[{fn, args_raw, has_ptr_args, arg_count}]
      visible_score        : int  (call sites with ≥1 ptr arg)
      total_spatial_calls  : int
      spatial_visibility_pct : float  (visible_score / total × 100)
    """
    typed_alloca_count = len(_TYPED_ALLOCA_RE.findall(ir_text))

    spatial_ops = []
    for line in ir_text.splitlines():
        # Check LLVM intrinsics first (source-compiled IR: @llvm.memcpy.p0.p0.i64 etc.)
        im = SPATIAL_INTRINSIC_RE.search(line)
        if im:
            fn = im.group(1)
            args_raw = im.group(2)
            has_ptr = bool(_PTR_ARG_RE.search(args_raw))
            arg_count = len(args_raw.split(',')) if args_raw.strip() else 0
            spatial_ops.append({
                "fn": fn, "args_raw": args_raw.strip()[:80],
                "has_ptr_args": has_ptr, "arg_count": arg_count,
            })
            continue

        # Check named spatial ops (dynamic_memcpy, memcpy, etc.)
        m = _CALL_RE.search(line)
        if not m:
            continue
        fn = _fn(m)
        if fn not in SPATIAL_OPS:
            continue
        call_m = re.search(
            r'call\s+.*?@(?:"[^"]+"|' + re.escape(fn) + r')\s*\(([^)]*)\)',
            line
        )
        args_raw = call_m.group(1) if call_m else ""
        has_ptr  = bool(_PTR_ARG_RE.search(args_raw))
        arg_count = len(args_raw.split(',')) if args_raw.strip() else 0
        spatial_ops.append({
            "fn": fn, "args_raw": args_raw.strip()[:80],
            "has_ptr_args": has_ptr, "arg_count": arg_count,
        })

    total  = len(spatial_ops)
    # Strict: only count call sites where ≥1 argument has a pointer type.
    # Integer-typed i64 args do NOT qualify — they carry no spatial semantics.
    visible = sum(1 for op in spatial_ops if op["has_ptr_args"])
    pct    = round(visible / total * 100.0, 1) if total > 0 else 0.0

    return {
        "typed_alloca_count":      typed_alloca_count,
        "spatial_ops":             spatial_ops,
        "visible_score":           visible,
        "total_spatial_calls":     total,
        "spatial_visibility_pct":  pct,
    }


def main() -> int:
    p = argparse.ArgumentParser(
        description='Spatial structure checker for CWE-121 negative control.'
    )
    p.add_argument('input', help='LLVM IR .ll file')
    p.add_argument('--json',    action='store_true')
    p.add_argument('--verbose', '-v', action='store_true')
    args = p.parse_args()

    ir_path = Path(args.input)
    if not ir_path.exists():
        print(f'ERROR: {ir_path}', file=sys.stderr); return 1

    result = analyse(ir_path.read_text(errors='replace'))
    result['file'] = str(ir_path)

    if args.json:
        print(json.dumps(result, indent=2))
        return 0

    print(f'[spatial_checker] {ir_path.name}')
    print(f'  Typed-alloca count       : {result["typed_alloca_count"]}')
    print(f'  Spatial-op call sites    : {result["total_spatial_calls"]}')
    print(f'  With visible args        : {result["visible_score"]}')
    print(f'  Spatial visibility score : {result["spatial_visibility_pct"]}%')

    if args.verbose and result['spatial_ops']:
        print('  Details:')
        for op in result['spatial_ops']:
            flag = '✓' if op['has_ptr_args'] else '✗'
            print(f'    [{flag}] {op["fn"]}({op["args_raw"]}) — {op["arg_count"]} args')

    return 0


if __name__ == '__main__':
    sys.exit(main())
