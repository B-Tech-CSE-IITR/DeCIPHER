#!/usr/bin/env python3
"""
taint_tracer.py — Lightweight IR-level Source→Sink Taint Path Finder  v2

Parses an LLVM IR (.ll) file, builds a call graph, then finds every function
that TRANSITIVELY calls at least one taint SOURCE and at least one taint SINK.

Algorithm (correct for both flat and revng-thunk call structures):
  1. Build the call graph: {fn: set_of_direct_callees}.
  2. For every function F, compute its transitive closure of callees.
  3. Report every F whose closure intersects BOTH the TAINT_SOURCES set
     AND the TAINT_SINKS set.

This handles the revng thunk pattern:
  bad_func → fgets_thunk (calls fgets)        — taint source path
  bad_func → system_thunk (calls system)      — taint sink path
  ⟹ bad_func is reported as an injection point.

And also handles the direct case (baseline source compiled with -O0):
  bad_func directly calls fgets and system    — also reported.

Key thesis property:
  Before translation: @dynamic_fgets / @dynamic_system ∉ source/sink sets → 0.
  After translation:  @fgets / @system ∈ source/sink sets → paths found.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

# ─────────────────────────────────────────────────────────────────────────────
#  Taint configuration
# ─────────────────────────────────────────────────────────────────────────────
TAINT_SOURCES: frozenset[str] = frozenset({
    # Standard libc I/O — recognised AFTER stub translation
    "fgets", "fread", "fgetc", "gets", "scanf", "fscanf", "sscanf",
    "getenv",
    "recv", "recvfrom", "read",
    # NOTE: dynamic_* stub names are intentionally EXCLUDED.
    # A pre-translation lifted IR will therefore score 0 detections,
    # demonstrating that stub translation is required for analysis.
})

TAINT_SINKS: frozenset[str] = frozenset({
    # Command-execution sinks (CWE-78)
    "system", "popen",
    "execl", "execle", "execlp", "execv", "execve", "execvp", "execvpe",
    # Format-string sinks (CWE-134) — uncontrolled format arg leads to arbitrary
    # read/write; recognised AFTER stub translation renames dynamic_printf → printf
    "printf", "fprintf", "snprintf", "sprintf",
    "vprintf", "vfprintf", "vsprintf", "vsnprintf",
    # dynamic_* intentionally excluded — see NOTE above
})

# ─────────────────────────────────────────────────────────────────────────────
#  IR call-graph builder
# ─────────────────────────────────────────────────────────────────────────────
# LLVM IR identifier: either @"anything-including-colons" or @word.chars
# Capture group layout:  g1 = quoted name body,  g2 = unquoted name
_FN_CAP  = r'@(?:"([^"]+)"|([\w.]+))'
_DEF_RE  = re.compile(r'^define\s+.*?' + _FN_CAP + r'\s*\(')
_CALL_RE = re.compile(r'\bcall\s+.*?'  + _FN_CAP + r'\s*\(')
_END_RE  = re.compile(r'^\}')


def _name(m: re.Match, g1: int = 1, g2: int = 2) -> str:
    """Return the function name from a match that used _FN_CAP groups."""
    return m.group(g1) or m.group(g2) or ""


def build_call_graph(ir_text: str) -> dict[str, set[str]]:
    graph: dict[str, set[str]] = {}
    current: str | None = None
    for line in ir_text.splitlines():
        m = _DEF_RE.match(line)
        if m:
            current = _name(m)
            graph.setdefault(current, set())
            continue
        if _END_RE.match(line):
            current = None
            continue
        if current is None:
            continue
        for cm in _CALL_RE.finditer(line):
            callee = _name(cm)
            if callee:
                graph[current].add(callee)
    return graph


# ─────────────────────────────────────────────────────────────────────────────
#  Transitive callee computation (iterative DFS, cycle-safe)
# ─────────────────────────────────────────────────────────────────────────────
def _transitive_callees(
    start: str,
    graph: dict[str, set[str]],
    memo:  dict[str, set[str]],
) -> set[str]:
    if start in memo:
        return memo[start]

    # Iterative DFS
    result: set[str] = set()
    stack  = [start]
    on_stack: set[str] = {start}

    while stack:
        fn = stack[-1]
        children = graph.get(fn, set()) - on_stack - result
        # Find an unvisited child not already memoised
        next_fn = next(
            (c for c in children if c in graph and c not in memo),
            None,
        )
        if next_fn:
            stack.append(next_fn)
            on_stack.add(next_fn)
        else:
            stack.pop()
            on_stack.discard(fn)
            fn_callees = graph.get(fn, set())
            # Collect memo results for already-memoised children
            expanded: set[str] = set(fn_callees)
            for c in fn_callees:
                if c in memo:
                    expanded |= memo[c]
            memo[fn] = expanded
            result = memo.get(start, set())

    return memo.get(start, set())


def all_transitive_callees(
    graph: dict[str, set[str]],
) -> dict[str, set[str]]:
    memo: dict[str, set[str]] = {}
    for fn in graph:
        _transitive_callees(fn, graph, memo)
    return memo


# ─────────────────────────────────────────────────────────────────────────────
#  Injection point finder
# ─────────────────────────────────────────────────────────────────────────────
def find_injection_points(
    graph:   dict[str, set[str]],
    sources: frozenset[str] = TAINT_SOURCES,
    sinks:   frozenset[str] = TAINT_SINKS,
) -> list[dict]:
    """
    Return records for every function that transitively calls ≥1 source
    AND ≥1 sink.
    """
    tc_map = all_transitive_callees(graph)
    results: list[dict] = []

    for fn, tc in tc_map.items():
        src_hit = tc & sources
        snk_hit = tc & sinks
        if src_hit and snk_hit:
            # Determine how each source/sink is reached (direct vs transitive)
            direct_callees = graph.get(fn, set())
            results.append({
                "function":     fn,
                "sources_hit":  sorted(src_hit),
                "sinks_hit":    sorted(snk_hit),
                "direct_src":   sorted(src_hit & direct_callees),
                "direct_snk":   sorted(snk_hit & direct_callees),
                "via_thunk":    bool((src_hit | snk_hit) - direct_callees),
            })

    # Sort: direct injections first, then by fn name
    results.sort(key=lambda r: (r["via_thunk"], r["function"]))
    return results


# ─────────────────────────────────────────────────────────────────────────────
#  CLI
# ─────────────────────────────────────────────────────────────────────────────
def main() -> int:
    p = argparse.ArgumentParser(
        description='IR-level taint source→sink reachability checker for CWE-78.'
    )
    p.add_argument('input', help='LLVM IR .ll file')
    p.add_argument('--verbose', '-v', action='store_true')
    p.add_argument('--json', action='store_true')
    args = p.parse_args()

    ir_path = Path(args.input)
    if not ir_path.exists():
        print(f'ERROR: {ir_path}', file=sys.stderr); return 1

    ir_text = ir_path.read_text(encoding='utf-8', errors='replace')
    graph   = build_call_graph(ir_text)
    results = find_injection_points(graph)

    if args.verbose:
        all_callees: set[str] = set()
        for s in graph.values():
            all_callees |= s
        found_src = sorted(all_callees & TAINT_SOURCES)
        found_snk = sorted(all_callees & TAINT_SINKS)
        print(f'[taint_tracer] Functions defined  : {len(graph)}')
        print(f'[taint_tracer] Taint sources seen : {found_src}')
        print(f'[taint_tracer] Taint sinks seen   : {found_snk}')

    if args.json:
        print(json.dumps({'file': str(ir_path), 'injections': results}, indent=2))
        return 0

    count = len(results)
    print(f'[taint_tracer] {ir_path.name}: {count} injection point(s)')
    for rec in results:
        kind = "via thunk" if rec["via_thunk"] else "direct"
        print(f'  ⚡ {rec["function"]}()  [{kind}]')
        print(f'     sources: {", ".join(rec["sources_hit"])}')
        print(f'     sinks  : {", ".join(rec["sinks_hit"])}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
