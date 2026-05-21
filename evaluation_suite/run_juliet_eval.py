#!/usr/bin/env python3
"""
run_juliet_eval.py — DeCHIPHER Tier-1 Micro-Evaluation Pipeline
                     (NIST Juliet CWE401 Memory Leak subset)

Processes 5 pre-compiled Juliet CWE401 test binaries through the full
DeCHIPHER evaluation chain:
  A. Lift each binary with revng → <test>_lifted.ll
  B. Translate stubs (translate_stubs.py v2) → <test>_lifted_translated.ll
  C. Validate translated IR with llvm-as-16
  D. SVF saber on baseline linked bitcode → <test>_baseline_svf.log
  E. SVF saber on translated lifted IR → <test>_lifted_svf.log
  F. Parse logs, compute retention rate, append to JULIET_EVALUATION_REPORT.md

Usage:
  python3 run_juliet_eval.py [--skip-lift] [--force]
"""

from __future__ import annotations

import argparse
import os
import re
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

# ─────────────────────────────────────────────────────────────────────────────
#  Paths
# ─────────────────────────────────────────────────────────────────────────────
EVAL_ROOT    = Path(__file__).resolve().parent
JULIET_ROOT  = EVAL_ROOT / "juliet_micro"
BUILD_DIR    = JULIET_ROOT / "build"
RESULTS_DIR  = EVAL_ROOT / "results" / "vuln_analysis"
LOG_DIR      = RESULTS_DIR / "logs" / "juliet_cwe401"
REPORT_FILE  = RESULTS_DIR / "reports" / "JULIET_EVALUATION_REPORT.md"

TRANSLATE_STUBS = EVAL_ROOT / "translate_stubs.py"

SVF15_BIN    = EVAL_ROOT / "svf-install" / "bin"
SVF15_EXTAPI = EVAL_ROOT / "svf-install" / "lib" / "extapi.bc"
SVF16_BIN    = EVAL_ROOT / "svf-install-llvm16" / "bin"
SVF16_EXTAPI = EVAL_ROOT / "svf-install-llvm16" / "lib" / "extapi.bc"

DECIPHER_ROOT = EVAL_ROOT.parent
REVNG        = "revng"
LLVM16_BIN   = DECIPHER_ROOT / "llvm/llvm16/build/bin"
LLVM16_DIS   = LLVM16_BIN / "llvm-dis"
LLVM16_AS    = LLVM16_BIN / "llvm-as"

# Short display names (stem only)
TESTS = [
    "CWE401_Memory_Leak__int_malloc_01",
    "CWE401_Memory_Leak__int64_t_malloc_01",
    "CWE401_Memory_Leak__char_malloc_01",
    "CWE401_Memory_Leak__malloc_realloc_int_01",
    "CWE401_Memory_Leak__malloc_realloc_char_01",
]

# ─────────────────────────────────────────────────────────────────────────────
#  Logging
# ─────────────────────────────────────────────────────────────────────────────
def _ts() -> str:
    return datetime.now().strftime("%H:%M:%S")

def log(msg: str) -> None:
    print(f"[{_ts()}] {msg}", flush=True)

def log_ok(msg: str) -> None:
    print(f"[{_ts()}]   ✓ {msg}", flush=True)

def log_warn(msg: str) -> None:
    print(f"[{_ts()}]   ⚠ {msg}", flush=True)

def log_err(msg: str) -> None:
    print(f"[{_ts()}]   ✗ {msg}", file=sys.stderr, flush=True)


# ─────────────────────────────────────────────────────────────────────────────
#  Shell runner
# ─────────────────────────────────────────────────────────────────────────────
def run(cmd: list, *, logfile: Path | None = None, timeout: int = 300,
        check: bool = True, env_extra: dict | None = None) -> int:
    cmd_s = [str(c) for c in cmd]
    env = {**os.environ, **(env_extra or {})}
    if logfile:
        logfile.parent.mkdir(parents=True, exist_ok=True)
        with logfile.open("w") as fh:
            r = subprocess.run(cmd_s, stdout=fh, stderr=subprocess.STDOUT,
                               env=env, timeout=timeout)
    else:
        r = subprocess.run(cmd_s, env=env, timeout=timeout)
    if check and r.returncode != 0:
        raise RuntimeError(f"cmd failed (rc={r.returncode}): {' '.join(cmd_s[:5])}")
    return r.returncode


# ─────────────────────────────────────────────────────────────────────────────
#  Phase A — Lift with revng
# ─────────────────────────────────────────────────────────────────────────────
def lift(test: str, work_dir: Path, force: bool) -> Path | None:
    lifted_ll = work_dir / f"{test}_lifted.ll"
    if lifted_ll.exists() and not force:
        log_ok(f"cached lifted IR: {lifted_ll.name}")
        return lifted_ll

    binary = BUILD_DIR / test
    if not binary.exists():
        log_err(f"binary not found: {binary}")
        return None

    resume  = work_dir / f"{test}-resume"
    model   = work_dir / f"{test}-model.yml"
    zstd_bc = work_dir / f"{test}-cleanup-ir.bc.zstd"
    bc      = work_dir / f"{test}-cleanup-ir.bc"
    resume.mkdir(parents=True, exist_ok=True)

    log(f"  [A.1] revng analyze …")
    run([REVNG, "analyze", "--resume", resume,
         "revng-initial-auto-analysis", binary, "-o", model])
    log(f"  [A.2] revng cleanup-ir …")
    run([REVNG, "artifact", "--resume", resume,
         "cleanup-ir", binary, "-o", zstd_bc])
    log(f"  [A.3] zstd decompress …")
    run(["zstd", "-d", "-f", zstd_bc, "-o", bc])
    log(f"  [A.4] llvm-dis …")
    run([LLVM16_DIS, bc, "-o", lifted_ll])

    log_ok(f"lifted IR: {lifted_ll.name}  ({lifted_ll.stat().st_size//1024} KB)")
    return lifted_ll


# ─────────────────────────────────────────────────────────────────────────────
#  Phase B+C — Translate + validate
# ─────────────────────────────────────────────────────────────────────────────
def translate_and_validate(test: str, lifted_ll: Path, work_dir: Path) \
        -> tuple[Path | None, bool]:
    translated_ll = work_dir / f"{test}_lifted_translated.ll"
    r = subprocess.run(
        [sys.executable, str(TRANSLATE_STUBS),
         str(lifted_ll), "-o", str(translated_ll)],
        capture_output=True, text=True,
    )
    print(r.stdout, end="")
    if r.returncode not in (0, 2):   # 2 = validation fail (still writes file)
        log_warn(f"translate_stubs.py stderr: {r.stderr[:200]}")

    # Validate with llvm-as-16
    bc_path = translated_ll.with_suffix(".bc")
    val = subprocess.run(
        [str(LLVM16_AS), str(translated_ll), "-o", str(bc_path)],
        capture_output=True, text=True,
    )
    valid = val.returncode == 0
    status = "PASS ✓" if valid else "FAIL ✗"
    log(f"  llvm-as-16 validation: {status}")
    if not valid:
        log_warn(val.stderr[:400])
    return (bc_path if valid else None), valid


# ─────────────────────────────────────────────────────────────────────────────
#  Phase D — SVF baseline
# ─────────────────────────────────────────────────────────────────────────────
def svf_baseline(test: str, log_path: Path) -> None:
    baseline_bc = BUILD_DIR / f"{test}_baseline.bc"
    if not baseline_bc.exists():
        log_warn(f"baseline bc not found: {baseline_bc}")
        log_path.write_text("ERROR: baseline bitcode missing\n")
        return
    saber = SVF15_BIN / "saber"
    run([saber, "-leak", "-dfree", f"-extapi={SVF15_EXTAPI}", str(baseline_bc)],
        logfile=log_path, timeout=120, check=False)
    log_ok(f"baseline SVF log: {log_path.stat().st_size // 1024} KB")


# ─────────────────────────────────────────────────────────────────────────────
#  Phase E — SVF lifted
# ─────────────────────────────────────────────────────────────────────────────
def svf_lifted(test: str, bc_path: Path, log_path: Path) -> None:
    saber16 = SVF16_BIN / "saber"
    extapi  = SVF16_EXTAPI
    if not saber16.exists():
        saber16, extapi = SVF15_BIN / "saber", SVF15_EXTAPI
    run([saber16, "-leak", "-dfree", f"-extapi={extapi}", str(bc_path)],
        logfile=log_path, timeout=120, check=False)
    log_ok(f"lifted SVF log: {log_path.stat().st_size // 1024} KB")


# ─────────────────────────────────────────────────────────────────────────────
#  Log parsing
# ─────────────────────────────────────────────────────────────────────────────
_LEAK_RE     = re.compile(r'NeverFree|PartialLeak|MemLeak|memory.leak', re.I)
_DFREE_RE    = re.compile(r'DoubleFree|double.free', re.I)
_TOTAL_RE    = re.compile(r'TotalBugs?\s*[=:]\s*(\d+)', re.I)


class SVFResult:
    def __init__(self, path: Path):
        self.path = path
        raw = path.read_text(errors='replace') if path.exists() else ""
        self.error = ("ERROR" in raw[:300] and len(raw) < 400) or \
                     ("Unknown option" in raw[:200])
        lines = raw.splitlines()

        self.leaks      = [l for l in lines if _LEAK_RE.search(l)]
        self.dfree      = [l for l in lines if _DFREE_RE.search(l)]
        self.total      = 0

        for l in lines:
            m = _TOTAL_RE.search(l)
            if m:
                self.total = int(m.group(1)); break
        if self.total == 0:
            self.total = len(self.leaks) + len(self.dfree)

    @property
    def summary(self) -> str:
        parts = []
        if self.leaks:  parts.append(f"Leak={len(self.leaks)}")
        if self.dfree:  parts.append(f"DFree={len(self.dfree)}")
        return (", ".join(parts) or "0") + f" [SVF total={self.total}]"


def retention(base: SVFResult, lifted: SVFResult) -> float | None:
    if base.error or lifted.error:
        return None
    if base.total == 0:
        return 100.0
    return round(lifted.total / base.total * 100.0, 1)


# ─────────────────────────────────────────────────────────────────────────────
#  Report
# ─────────────────────────────────────────────────────────────────────────────
_HDR = (
    "| Juliet Test Case | Baseline Leaks | Lifted Leaks | Retention (%) |\n"
    "|------------------|---------------:|-------------:|--------------:|\n"
)


def _init_report() -> None:
    if REPORT_FILE.exists():
        return
    REPORT_FILE.parent.mkdir(parents=True, exist_ok=True)
    REPORT_FILE.write_text(
        "# DeCHIPHER Tier-1 Micro-Evaluation — NIST Juliet CWE401\n\n"
        f"Generated: {datetime.now().strftime('%Y-%m-%d')}\n\n"
        "## Summary Table\n\n" + _HDR
    )


def append_row(test: str, base: SVFResult, lifted: SVFResult,
               ret: float | None) -> None:
    _init_report()
    short = test.replace("CWE401_Memory_Leak__", "").replace("_01", "")
    ret_s = f"{ret:.1f}" if ret is not None else "N/A"
    row = (f"| `{short}` | {base.total} | {lifted.total} | {ret_s} |\n")
    with REPORT_FILE.open("a") as fh:
        fh.write(row)


# ─────────────────────────────────────────────────────────────────────────────
#  Main
# ─────────────────────────────────────────────────────────────────────────────
def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser()
    p.add_argument("--skip-lift", action="store_true")
    p.add_argument("--force", action="store_true")
    return p.parse_args()


def main() -> int:
    args = parse_args()

    log("DeCHIPHER Juliet Tier-1 Micro-Evaluation Pipeline")
    log(f"Tests  : {len(TESTS)}")
    log(f"Results: {RESULTS_DIR}")

    # Wipe report so this run is fresh
    REPORT_FILE.unlink(missing_ok=True)

    revng_ok = REVNG.exists()
    if not revng_ok:
        log_warn(f"revng not at {REVNG} — lifting will be skipped; "
                 "cached _lifted.ll will be used if present")

    rows: list[tuple] = []

    for test in TESTS:
        print()
        log(f"────── {test} ──────")
        work_dir = RESULTS_DIR / "juliet" / test
        work_dir.mkdir(parents=True, exist_ok=True)

        # ── A: lift ──────────────────────────────────────────────────────────
        lifted_ll: Path | None = None
        if not args.skip_lift and revng_ok:
            try:
                lifted_ll = lift(test, work_dir, args.force)
            except Exception as exc:
                log_err(f"lift failed: {exc}")
        else:
            cached = work_dir / f"{test}_lifted.ll"
            if cached.exists():
                log_ok(f"--skip-lift: using {cached.name}")
                lifted_ll = cached
            else:
                log_warn("no cached lifted IR; phases B–E will use baseline only")

        # ── B+C: translate + validate ─────────────────────────────────────────
        lifted_bc: Path | None = None
        valid = False
        if lifted_ll is not None:
            try:
                lifted_bc, valid = translate_and_validate(test, lifted_ll, work_dir)
            except Exception as exc:
                log_err(f"translate/validate failed: {exc}")

        # ── D: SVF baseline ───────────────────────────────────────────────────
        LOG_DIR.mkdir(parents=True, exist_ok=True)
        base_log = LOG_DIR / f"{test}_baseline_svf.log"
        try:
            svf_baseline(test, base_log)
        except Exception as exc:
            log_err(f"SVF baseline failed: {exc}")
            base_log.write_text(f"ERROR: {exc}\n")

        # ── E: SVF lifted ─────────────────────────────────────────────────────
        lift_log = LOG_DIR / f"{test}_lifted_svf.log"
        if lifted_bc is not None:
            try:
                svf_lifted(test, lifted_bc, lift_log)
            except Exception as exc:
                log_err(f"SVF lifted failed: {exc}")
                lift_log.write_text(f"ERROR: {exc}\n")
        else:
            lift_log.write_text("SKIPPED: no translated IR available\n")

        # ── F: collect results ────────────────────────────────────────────────
        base_r   = SVFResult(base_log)
        lifted_r = SVFResult(lift_log)
        ret      = retention(base_r, lifted_r)

        log(f"  baseline : {base_r.summary}")
        log(f"  lifted   : {lifted_r.summary}")
        ret_str = f"{ret:.1f}%" if ret is not None else "N/A"
        log(f"  retention: {ret_str}")

        append_row(test, base_r, lifted_r, ret)
        rows.append((test, base_r, lifted_r, ret))

    # ── Final console table ───────────────────────────────────────────────────
    print()
    print("═" * 72)
    print("  JULIET TIER-1 MICRO-EVALUATION — FINAL RESULTS")
    print("═" * 72)
    print(f"  {'Test Case':<40} {'Base':>6} {'Lift':>6} {'Retain':>8}")
    print(f"  {'-'*40} {'-'*6} {'-'*6} {'-'*8}")
    for test, b, l, r in rows:
        short = test.replace("CWE401_Memory_Leak__","").replace("_01","")
        ret_s = f"{r:.1f}%" if r is not None else "N/A"
        print(f"  {short:<40} {b.total:>6} {l.total:>6} {ret_s:>8}")
    print("═" * 72)
    print()
    log(f"Report: {REPORT_FILE}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
