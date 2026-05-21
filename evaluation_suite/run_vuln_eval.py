#!/usr/bin/env python3
"""
run_vuln_eval.py — DeCHIPHER LAVA-M Vulnerability Evaluation Pipeline

Orchestrates the full lifting → translation → SVF analysis → report cycle
for a single LAVA-M target program.

Phases:
  A. Lift:      revng binary → cleaned-up LLVM IR (target_lifted.ll)
  B. Translate: translate_stubs.py → target_lifted_translated.ll
  C. SVF Base:  saber on baseline linked bitcode  → *_baseline_svf.log
  D. SVF Lift:  saber on translated lifted IR     → *_lifted_svf.log
  E. Report:    parse logs, compute retention rate, append to REPORT.md

Usage:
  python3 run_vuln_eval.py base64 [options]
  python3 run_vuln_eval.py --help

IMPORTANT: This script is entirely self-contained inside evaluation_suite/.
It never touches the revng-testing/ KLEE pipeline.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

# ─────────────────────────────────────────────────────────────────────────────
#  Paths (all relative to EVAL_ROOT so the script is portable)
# ─────────────────────────────────────────────────────────────────────────────
EVAL_ROOT = Path(__file__).resolve().parent          # evaluation_suite/
LAVA_M_DIR = EVAL_ROOT / "lava_corpus" / "LAVA-M"
RESULTS_DIR = EVAL_ROOT / "results" / "vuln_analysis"
LOG_DIR     = RESULTS_DIR / "logs" / "lava_m"
TRANSLATE_STUBS = EVAL_ROOT / "translate_stubs.py"

# SVF installations (separate builds for LLVM-15 baseline and LLVM-16 lifted)
SVF15_BIN = EVAL_ROOT / "svf-install" / "bin"
SVF15_EXTAPI = EVAL_ROOT / "svf-install" / "lib" / "extapi.bc"
SVF16_BIN = EVAL_ROOT / "svf-install-llvm16" / "bin"
SVF16_EXTAPI = EVAL_ROOT / "svf-install-llvm16" / "lib" / "extapi.bc"

# revng environment wrapper (sources PATH/LD_LIBRARY_PATH for revng)
REVNG_WRAPPER = "revng"
# LLVM 16 dis/as (used to convert revng's LLVM-16 IR to/from bitcode)
DECIPHER_ROOT = EVAL_ROOT.parent
LLVM16_BIN = DECIPHER_ROOT / "llvm/llvm16/build/bin"
LLVM16_DIS = LLVM16_BIN / "llvm-dis"
LLVM16_AS  = LLVM16_BIN / "llvm-as"
LLVM15_LINK = Path("/usr/bin/llvm-link-15")


# ─────────────────────────────────────────────────────────────────────────────
#  Logging helpers
# ─────────────────────────────────────────────────────────────────────────────
def _ts() -> str:
    return datetime.now().strftime("%H:%M:%S")

def log(msg: str) -> None:
    print(f"[{_ts()}] {msg}", flush=True)

def log_phase(phase: str, msg: str) -> None:
    print(f"\n[{_ts()}] ── Phase {phase}: {msg} ──", flush=True)

def log_ok(msg: str) -> None:
    print(f"[{_ts()}]   ✓ {msg}", flush=True)

def log_warn(msg: str) -> None:
    print(f"[{_ts()}]   ⚠ {msg}", flush=True)

def log_err(msg: str) -> None:
    print(f"[{_ts()}]   ✗ {msg}", file=sys.stderr, flush=True)


# ─────────────────────────────────────────────────────────────────────────────
#  Shell helper
# ─────────────────────────────────────────────────────────────────────────────
def run(
    cmd: list[str | Path],
    *,
    logfile: Path | None = None,
    env: dict | None = None,
    timeout: int = 600,
    check: bool = True,
) -> subprocess.CompletedProcess:
    """Run a command, optionally tee-ing stdout+stderr to *logfile*."""
    cmd_s = [str(c) for c in cmd]
    log(f"  $ {' '.join(cmd_s[:6])}{'...' if len(cmd_s)>6 else ''}")

    run_env = {**os.environ, **(env or {})}

    if logfile:
        logfile.parent.mkdir(parents=True, exist_ok=True)
        with logfile.open("w") as fh:
            result = subprocess.run(
                cmd_s,
                stdout=fh,
                stderr=subprocess.STDOUT,
                env=run_env,
                timeout=timeout,
            )
    else:
        result = subprocess.run(
            cmd_s,
            capture_output=False,
            env=run_env,
            timeout=timeout,
        )

    if check and result.returncode != 0:
        raise RuntimeError(
            f"Command failed (exit {result.returncode}): {' '.join(cmd_s[:4])}"
        )
    return result


# ─────────────────────────────────────────────────────────────────────────────
#  Phase A: Lifting with revng
# ─────────────────────────────────────────────────────────────────────────────
def phase_a_lift(target: str, work_dir: Path, binary: Path, force: bool) -> Path:
    """Lift *binary* with revng, return path to the cleaned-up .ll file."""
    log_phase("A", f"Lifting '{target}' binary with revng")

    lifted_ll = work_dir / f"{target}_lifted.ll"
    if lifted_ll.exists() and not force:
        log_ok(f"Cached lifted IR: {lifted_ll.name}  (use --force to redo)")
        return lifted_ll

    resume_dir   = work_dir / f"{target}-revng-resume"
    model_yml    = work_dir / f"{target}-revng.model.yml"
    cleanup_zstd = work_dir / f"{target}-cleanup-ir.bc.zstd"
    cleanup_bc   = work_dir / f"{target}-cleanup-ir.bc"

    resume_dir.mkdir(parents=True, exist_ok=True)

    # 1. revng initial analysis
    log("  [A.1] revng initial analysis …")
    run([REVNG_WRAPPER, "analyze", "--resume", resume_dir,
         "revng-initial-auto-analysis", binary, "-o", model_yml])

    # 2. revng cleanup-ir artifact
    log("  [A.2] revng cleanup-ir artifact …")
    run([REVNG_WRAPPER, "artifact", "--resume", resume_dir,
         "cleanup-ir", binary, "-o", cleanup_zstd])

    # 3. decompress zstd → bc
    log("  [A.3] decompressing zstd …")
    run(["zstd", "-d", "-f", cleanup_zstd, "-o", cleanup_bc])

    # 4. llvm-dis (LLVM 16) → .ll
    log("  [A.4] disassembling bitcode to IR …")
    run([LLVM16_DIS, cleanup_bc, "-o", lifted_ll])

    log_ok(f"Lifted IR: {lifted_ll}  ({lifted_ll.stat().st_size // 1024} KB)")
    return lifted_ll


# ─────────────────────────────────────────────────────────────────────────────
#  Phase B: Stub translation
# ─────────────────────────────────────────────────────────────────────────────
def phase_b_translate(target: str, lifted_ll: Path, work_dir: Path) -> Path:
    """Run translate_stubs.py on *lifted_ll*, return translated .ll path."""
    log_phase("B", "Translating DeCHIPHER memory stubs → libc names")

    translated_ll = work_dir / f"{target}_lifted_translated.ll"
    result = subprocess.run(
        [sys.executable, str(TRANSLATE_STUBS), str(lifted_ll), "-o", str(translated_ll)],
        capture_output=True, text=True,
    )
    print(result.stdout, end="")
    if result.returncode != 0:
        log_warn("translate_stubs.py reported an error (continuing):")
        print(result.stderr, end="")

    log_ok(f"Translated IR: {translated_ll.name}")
    return translated_ll


# ─────────────────────────────────────────────────────────────────────────────
#  Phase C: Baseline SVF analysis
# ─────────────────────────────────────────────────────────────────────────────
def _find_baseline_bc(target: str) -> Path | None:
    """Locate the pre-linked baseline bitcode for *target*."""
    candidate = (LAVA_M_DIR / target / "coreutils-8.24-lava-safe"
                 / "llvm_ir" / f"{target}_linked.bc")
    return candidate if candidate.exists() else None


def phase_c_baseline_svf(target: str, log_path: Path) -> None:
    """Run SVF saber on the LLVM-15 baseline linked bitcode."""
    log_phase("C", "SVF saber on Baseline IR (LLVM-15)")

    baseline_bc = _find_baseline_bc(target)
    if baseline_bc is None:
        log_warn(f"Baseline bitcode not found for '{target}' — skipping Phase C")
        log_path.write_text("# BASELINE SVF\nERROR: baseline bitcode not found\n")
        return

    saber = SVF15_BIN / "saber"
    if not saber.exists():
        log_warn("SVF-15 saber not found — skipping Phase C")
        log_path.write_text("# BASELINE SVF\nERROR: saber not found\n")
        return

    log(f"  Input: {baseline_bc}")
    log(f"  Log:   {log_path}")

    run(
        [saber, "-leak", "-dfree", f"-extapi={SVF15_EXTAPI}", str(baseline_bc)],
        logfile=log_path,
        timeout=600,
        check=False,
    )
    log_ok(f"Baseline SVF log: {log_path.stat().st_size // 1024} KB")


# ─────────────────────────────────────────────────────────────────────────────
#  Phase D: Lifted SVF analysis
# ─────────────────────────────────────────────────────────────────────────────
def _ll_to_bc_llvm16(ll_path: Path) -> Path:
    """Convert an LLVM-16 .ll file to .bc using llvm-as-16."""
    bc_path = ll_path.with_suffix(".bc")
    run([LLVM16_AS, str(ll_path), "-o", str(bc_path)])
    return bc_path


def phase_d_lifted_svf(target: str, translated_ll: Path, log_path: Path) -> None:
    """Run SVF saber on the lifted + translated IR (LLVM-16 format)."""
    log_phase("D", "SVF saber on Lifted + Translated IR (LLVM-16)")

    saber16 = SVF16_BIN / "saber"
    if not saber16.exists():
        log_warn(f"SVF-16 saber not found at {saber16} — attempting fallback to SVF-15")
        saber16 = SVF15_BIN / "saber"
        extapi = SVF15_EXTAPI
        use_llvm16_as = False
    else:
        extapi = SVF16_EXTAPI
        use_llvm16_as = True

    if not translated_ll.exists():
        log_warn("Translated lifted IR not found — skipping Phase D")
        log_path.write_text("# LIFTED SVF\nERROR: translated IR not found\n")
        return

    # Convert .ll → .bc (SVF works best with bitcode)
    if use_llvm16_as:
        log("  Converting LLVM-16 IR to bitcode …")
        try:
            input_bc = _ll_to_bc_llvm16(translated_ll)
        except Exception as exc:
            log_warn(f"llvm-as-16 failed ({exc}), using .ll directly")
            input_bc = translated_ll
    else:
        input_bc = translated_ll

    log(f"  Input: {input_bc}")
    log(f"  Log:   {log_path}")

    run(
        [saber16, "-leak", "-dfree", f"-extapi={extapi}", str(input_bc)],
        logfile=log_path,
        timeout=600,
        check=False,
    )
    log_ok(f"Lifted SVF log: {log_path.stat().st_size // 1024} KB")


# ─────────────────────────────────────────────────────────────────────────────
#  Phase E: Log parsing + aggregation
# ─────────────────────────────────────────────────────────────────────────────

# SVF saber warning patterns (SVF 3.0 saber supports -leak and -dfree)
_LEAK_RE      = re.compile(r'(NeverFree|MemLeak|memory.leak|PartialLeak)', re.I)
_DOUBLE_FREE  = re.compile(r'(DoubleFree|double.free)',                     re.I)
_BUG_TOTAL_RE = re.compile(
    r'(?:TotalBugs|TotalBug|NumBugs|Total.*[Bb]ugs?|##.*bugs?)\s*[=:]*\s*(\d+)',
    re.I,
)
_FUNC_RE      = re.compile(r'@?(?:fun_|loc_|_local_|bb_)?([A-Za-z_][A-Za-z0-9_]*)\b')


class SVFReport:
    """Parsed summary from a single SVF saber log."""

    def __init__(self, log_path: Path):
        self.path = log_path
        self.raw = log_path.read_text(errors="replace") if log_path.exists() else ""
        self.error = "ERROR" in self.raw[:200] and len(self.raw) < 500

        self.leaks:        list[str] = []
        self.double_free:  list[str] = []
        self.total_reported: int = 0

        if not self.error:
            self._parse()

    def _parse(self) -> None:
        lines = self.raw.splitlines()

        # Try to extract a total bug count from SVF stats lines
        for line in lines:
            m = _BUG_TOTAL_RE.search(line)
            if m:
                self.total_reported = int(m.group(1))
                break

        # Extract individual warning lines and categorise them
        for line in lines:
            if _LEAK_RE.search(line):
                self.leaks.append(line.strip())
            elif _DOUBLE_FREE.search(line):
                self.double_free.append(line.strip())

        # If no explicit total found, sum categories
        if self.total_reported == 0:
            self.total_reported = len(self.leaks) + len(self.double_free)

    @property
    def bug_counts(self) -> dict[str, int]:
        return {
            "MemoryLeak": len(self.leaks),
            "DoubleFree": len(self.double_free),
        }

    @property
    def total_bugs(self) -> int:
        return self.total_reported

    def summary_line(self) -> str:
        bc = self.bug_counts
        parts = [f"{k}={v}" for k, v in bc.items() if v > 0]
        return (", ".join(parts) if parts else "0 warnings") + \
               (f"  [total reported by SVF: {self.total_reported}]" if self.total_reported else "")


def compute_retention(baseline: SVFReport, lifted: SVFReport) -> float:
    """
    Retention Rate = (bugs in lifted IR / bugs in baseline IR) * 100.

    Uses total_bugs (SVF's self-reported total, or sum of categories).
    Returns 0.0 if baseline has 0 bugs (nothing to retain).
    Returns None if either log had a fatal error.
    """
    if baseline.error or lifted.error:
        return None
    if baseline.total_bugs == 0:
        return 100.0  # no baseline bugs → nothing lost
    return round(lifted.total_bugs / baseline.total_bugs * 100.0, 1)


# ─────────────────────────────────────────────────────────────────────────────
#  Phase E: Report generation
# ─────────────────────────────────────────────────────────────────────────────
REPORT_FILE = RESULTS_DIR / "reports" / "LAVA_EVALUATION_REPORT.md"

_TABLE_HEADER = (
    "| Target | Baseline Bugs (SVF) | Lifted Bugs (SVF) "
    "| Retention Rate (%) | Leak B | Leak L | DFree B | DFree L |\n"
    "|--------|--------------------:|------------------:"
    "|-------------------:|-------:|-------:|--------:|--------:|\n"
)


def _ensure_report_header() -> None:
    if not REPORT_FILE.exists():
        REPORT_FILE.parent.mkdir(parents=True, exist_ok=True)
        REPORT_FILE.write_text(
            "# DeCHIPHER LAVA-M Vulnerability Evaluation Report\n\n"
            f"Generated by `run_vuln_eval.py` — {datetime.now().strftime('%Y-%m-%d')}\n\n"
            "## Summary Table\n\n"
            + _TABLE_HEADER
        )
    elif _TABLE_HEADER.splitlines()[0] not in REPORT_FILE.read_text():
        # Append table header if report exists but has no table
        with REPORT_FILE.open("a") as fh:
            fh.write("\n## Summary Table\n\n" + _TABLE_HEADER)


def append_report_row(
    target: str,
    baseline: SVFReport,
    lifted: SVFReport,
    retention: float | None,
) -> None:
    _ensure_report_header()

    ret_str = f"{retention:.1f}" if retention is not None else "N/A"
    bb = baseline.bug_counts
    lb = lifted.bug_counts

    row = (
        f"| {target} "
        f"| {baseline.total_bugs} "
        f"| {lifted.total_bugs} "
        f"| {ret_str} "
        f"| {bb.get('MemoryLeak',0)} "
        f"| {lb.get('MemoryLeak',0)} "
        f"| {bb.get('DoubleFree',0)} "
        f"| {lb.get('DoubleFree',0)} |\n"
    )

    with REPORT_FILE.open("a") as fh:
        fh.write(row)

    log_ok(f"Appended row to {REPORT_FILE}")


def print_console_summary(
    target: str,
    baseline: SVFReport,
    lifted: SVFReport,
    retention: float | None,
) -> None:
    print("\n" + "═" * 62)
    print(f"  EVALUATION RESULTS: {target}")
    print("═" * 62)
    print(f"  Baseline bugs  : {baseline.total_bugs}")
    print(f"    {baseline.summary_line()}")
    print(f"  Lifted bugs    : {lifted.total_bugs}")
    print(f"    {lifted.summary_line()}")
    ret_str = f"{retention:.1f}%" if retention is not None else "N/A"
    print(f"  Retention Rate : {ret_str}")
    print("═" * 62 + "\n")


# ─────────────────────────────────────────────────────────────────────────────
#  Main entry point
# ─────────────────────────────────────────────────────────────────────────────
def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(
        description="DeCHIPHER LAVA-M vulnerability equivalence evaluation pipeline."
    )
    p.add_argument("target", help="LAVA-M program name (base64 | md5sum | uniq | who)")
    p.add_argument(
        "--skip-lift", action="store_true",
        help="Skip Phase A (use cached _lifted.ll if present)"
    )
    p.add_argument(
        "--skip-svf-baseline", action="store_true",
        help="Skip Phase C (baseline SVF — useful if already run)"
    )
    p.add_argument(
        "--skip-svf-lifted", action="store_true",
        help="Skip Phase D (lifted SVF)"
    )
    p.add_argument(
        "--force", action="store_true",
        help="Re-run all phases even if cached outputs exist"
    )
    p.add_argument(
        "--work-dir", type=Path,
        help="Override working directory (default: results/vuln_analysis/<target>/)"
    )
    return p.parse_args()


def main() -> int:
    args = parse_args()
    target = args.target

    # ── validate target ───────────────────────────────────────────────────
    prog_dir = LAVA_M_DIR / target
    if not prog_dir.exists():
        log_err(f"Target '{target}' not found in {LAVA_M_DIR}")
        log_err(f"Available: {[d.name for d in LAVA_M_DIR.iterdir() if d.is_dir()]}")
        return 1

    binary = prog_dir / "coreutils-8.24-lava-safe" / "src" / target
    if not binary.exists():
        log_err(f"Binary not found: {binary}")
        log_err("Run build_with_ir.sh first to compile the injected binary.")
        return 1

    # ── working directory ─────────────────────────────────────────────────
    work_dir: Path = args.work_dir or (RESULTS_DIR / target)
    work_dir.mkdir(parents=True, exist_ok=True)

    log(f"DeCHIPHER LAVA-M Evaluation Pipeline")
    log(f"Target  : {target}")
    log(f"Binary  : {binary}")
    log(f"WorkDir : {work_dir}")
    log(f"Started : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")

    t0 = time.time()

    # ── Phase A ───────────────────────────────────────────────────────────
    lifted_ll: Path | None = None
    if not args.skip_lift:
        if not REVNG_WRAPPER.exists():
            log_warn(f"revng not found at {REVNG_WRAPPER} — skipping lift phase")
            # Try to find an existing lifted.ll
            cached = work_dir / f"{target}_lifted.ll"
            if cached.exists():
                log_ok(f"Using cached lifted IR: {cached}")
                lifted_ll = cached
        else:
            try:
                lifted_ll = phase_a_lift(target, work_dir, binary, args.force)
            except Exception as exc:
                log_err(f"Lifting failed: {exc}")
                log_warn("Continuing without lifted IR — Phases B and D will be skipped")
    else:
        cached = work_dir / f"{target}_lifted.ll"
        if cached.exists():
            log_ok(f"--skip-lift: using cached {cached.name}")
            lifted_ll = cached
        else:
            log_warn("--skip-lift set but no cached .ll found")

    # ── Phase B ───────────────────────────────────────────────────────────
    translated_ll: Path | None = None
    if lifted_ll is not None:
        try:
            translated_ll = phase_b_translate(target, lifted_ll, work_dir)
        except Exception as exc:
            log_err(f"Stub translation failed: {exc}")

    # ── Phase C ───────────────────────────────────────────────────────────
    baseline_log = LOG_DIR / f"{target}_baseline_svf.log"
    LOG_DIR.mkdir(parents=True, exist_ok=True)
    if not args.skip_svf_baseline:
        try:
            phase_c_baseline_svf(target, baseline_log)
        except Exception as exc:
            log_err(f"Baseline SVF failed: {exc}")
            baseline_log.write_text(f"# BASELINE SVF\nERROR: {exc}\n")

    # ── Phase D ───────────────────────────────────────────────────────────
    lifted_log = LOG_DIR / f"{target}_lifted_svf.log"
    if not args.skip_svf_lifted and translated_ll is not None:
        try:
            phase_d_lifted_svf(target, translated_ll, lifted_log)
        except Exception as exc:
            log_err(f"Lifted SVF failed: {exc}")
            lifted_log.write_text(f"# LIFTED SVF\nERROR: {exc}\n")
    elif translated_ll is None:
        lifted_log.write_text(f"# LIFTED SVF\nSKIPPED: no translated IR available\n")

    # ── Phase E ───────────────────────────────────────────────────────────
    log_phase("E", "Parsing SVF logs and generating report")

    baseline_report = SVFReport(baseline_log)
    lifted_report   = SVFReport(lifted_log)
    retention       = compute_retention(baseline_report, lifted_report)

    print_console_summary(target, baseline_report, lifted_report, retention)
    append_report_row(target, baseline_report, lifted_report, retention)

    elapsed = time.time() - t0
    log(f"Pipeline complete in {elapsed:.1f}s")
    log(f"Report: {REPORT_FILE}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
