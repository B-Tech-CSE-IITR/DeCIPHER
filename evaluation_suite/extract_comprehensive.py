#!/usr/bin/env python3
"""
extract_comprehensive.py — DeCHIPHER Tier-1 Micro-Eval corpus extractor

Extracts 10 distinct testcases per CWE from juliet_v1.3.zip into
evaluation_suite/juliet_comprehensive/<CWE_short>/, plus the shared
testcasesupport/ directory needed for compilation.

Selection rules (per CWE):
  * Exclude Windows-only ("w32")
  * Exclude wchar_t variants (libc lift simpler with plain char)
  * Exclude multi-file partials (_NNa.c, _NNb.c, ...)
  * Exclude split good/bad files (_good* / _bad*)
  * Prefer .c over .cpp; CWE23 has only .cpp (its baseline)
  * Diversify by template base name (name without trailing _NN)
  * Pick the lowest flow-variant suffix per base for reproducibility
"""
from __future__ import annotations
import re, sys, zipfile
from collections import defaultdict
from pathlib import Path

PROJECT_ROOT = Path(__file__).parent
ZIP = PROJECT_ROOT / "juliet_micro/juliet_v1.3.zip"
DEST = PROJECT_ROOT / "juliet_comprehensive"

# Map "long Juliet name" → "short tag we use in output dir + report"
CWE_DIRS = {
    # Temporal
    "CWE415_Double_Free":                          "CWE415",
    "CWE416_Use_After_Free":                       "CWE416",
    "CWE401_Memory_Leak":                          "CWE401",
    # Taint / Injection
    "CWE78_OS_Command_Injection":                  "CWE78",
    "CWE134_Uncontrolled_Format_String":           "CWE134",
    "CWE23_Relative_Path_Traversal":               "CWE23",   # = canonical CWE-20 child
    # Spatial (negative control)
    "CWE121_Stack_Based_Buffer_Overflow":          "CWE121",
    "CWE122_Heap_Based_Buffer_Overflow":           "CWE122",
    "CWE126_Buffer_Overread":                      "CWE126",  # = canonical CWE-125 child
    "CWE124_Buffer_Underwrite":                    "CWE124",  # = canonical CWE-787 child
    # Logic / Math
    "CWE190_Integer_Overflow":                     "CWE190",
    "CWE191_Integer_Underflow":                    "CWE191",
    "CWE476_NULL_Pointer_Dereference":             "CWE476",
}
TARGET_PER_CWE = 10

_FLOW_RE = re.compile(r"_(\d+)\.c(pp)?$")

def is_usable(bn: str) -> bool:
    if "w32" in bn:                                return False
    if "wchar_t" in bn:                            return False
    if re.search(r"_\d+[a-z]\.c(pp)?$", bn):       return False  # multi-file
    if "_good" in bn or "_bad" in bn:              return False
    return bn.endswith(".c") or bn.endswith(".cpp")

def base_name(bn: str) -> str:
    """Strip trailing _NN.c[pp] flow-variant suffix; return template base."""
    return _FLOW_RE.sub("", bn)

def flow_idx(bn: str) -> int:
    m = _FLOW_RE.search(bn)
    return int(m.group(1)) if m else 999

def select_for_cwe(z: zipfile.ZipFile, long_name: str) -> list[str]:
    """Return up to TARGET_PER_CWE zip member paths for this CWE."""
    candidates = [n for n in z.namelist()
                  if f"/{long_name}/" in n and is_usable(n.rsplit("/", 1)[-1])]
    # Group by base template name; for each base, keep the lowest flow variant
    by_base: dict[str, str] = {}
    for n in candidates:
        bn = n.rsplit("/", 1)[-1]
        b = base_name(bn)
        # Prefer .c over .cpp when both exist for the same base
        cur = by_base.get(b)
        if cur is None:
            by_base[b] = n
        else:
            cur_bn = cur.rsplit("/", 1)[-1]
            cur_is_c = cur_bn.endswith(".c")
            new_is_c = bn.endswith(".c")
            if new_is_c and not cur_is_c:
                by_base[b] = n
            elif new_is_c == cur_is_c and flow_idx(bn) < flow_idx(cur_bn):
                by_base[b] = n
    # Sort base names for reproducibility, take first N
    bases = sorted(by_base.keys())[:TARGET_PER_CWE]
    return [by_base[b] for b in bases]

def main():
    if not ZIP.exists():
        sys.exit(f"ERROR: {ZIP} not found")
    DEST.mkdir(parents=True, exist_ok=True)

    summary: list[tuple[str, str, int]] = []
    with zipfile.ZipFile(ZIP) as z:
        # 1. Extract testcasesupport/ once (shared)
        sup_dest = DEST / "testcasesupport"
        sup_dest.mkdir(exist_ok=True)
        for n in z.namelist():
            if "/testcasesupport/" in n and not n.endswith("/"):
                bn = n.rsplit("/", 1)[-1]
                (sup_dest / bn).write_bytes(z.read(n))
        print(f"[extract] testcasesupport/ → {sup_dest} "
              f"({len(list(sup_dest.iterdir()))} files)")

        # 2. Extract per-CWE selections
        for long_name, short in CWE_DIRS.items():
            cwe_dest = DEST / short
            cwe_dest.mkdir(exist_ok=True)
            picks = select_for_cwe(z, long_name)
            for n in picks:
                bn = n.rsplit("/", 1)[-1]
                (cwe_dest / bn).write_bytes(z.read(n))
                # Also extract any header siblings used (.h with same base name)
                # — Juliet rarely needs these for standalone files, skip
            summary.append((short, long_name, len(picks)))
            sample = ", ".join(p.rsplit("/", 1)[-1] for p in picks[:2])
            print(f"[extract] {short:<8} {len(picks):>2}/{TARGET_PER_CWE}  "
                  f"e.g. {sample}…")

    # 3. Print summary
    print("\n=== Extraction summary ===")
    print(f"{'CWE':<10} {'Picked':>6}  Long name")
    total = 0
    for short, long_name, n in summary:
        print(f"{short:<10} {n:>6}  {long_name}")
        total += n
    print(f"\nTotal: {total} testcases across {len(summary)} CWEs")
    print(f"Destination: {DEST}")

if __name__ == "__main__":
    main()
