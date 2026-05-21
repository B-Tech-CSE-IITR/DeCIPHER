#!/usr/bin/env python3
"""
run_taint_eval.py — DeCHIPHER CWE-78 Taint Analysis Evaluation Pipeline

Two-analysis strategy per test case:
  A. SVF saber -leak   : detects popen/fopen handle leaks (resource safety)
  B. taint_tracer.py   : IR-level source→sink reachability (command injection)

Run on both Baseline IR and Translated Lifted IR. The key thesis property:

  Pre-translation lifted IR → taint_tracer finds 0 paths
                              (dynamic_fgets/dynamic_system not in source/sink sets)
  Post-translation lifted IR → taint_tracer finds same paths as baseline
                              (fgets/system now recognised)

Usage:
  python3 run_taint_eval.py [--skip-lift] [--force]
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

# ─────────────────────────────────────────────────────────────────────────────
EVAL_ROOT   = Path(__file__).resolve().parent
TAINT_ROOT  = EVAL_ROOT / "juliet_taint"
BUILD_DIR   = TAINT_ROOT / "build"
RESULTS_DIR = EVAL_ROOT / "results" / "vuln_analysis"
LOG_DIR     = RESULTS_DIR / "logs" / "juliet_cwe78"
REPORT_FILE = RESULTS_DIR / "reports" / "JULIET_TAINT_REPORT.md"

TRANSLATE   = EVAL_ROOT / "translate_stubs.py"
TRACER      = EVAL_ROOT / "taint_tracer.py"

SVF15_BIN   = EVAL_ROOT / "svf-install" / "bin"
SVF15_EXT   = EVAL_ROOT / "svf-install" / "lib" / "extapi.bc"
SVF16_BIN   = EVAL_ROOT / "svf-install-llvm16" / "bin"
SVF16_EXT   = EVAL_ROOT / "svf-install-llvm16" / "lib" / "extapi.bc"

DECIPHER_ROOT = EVAL_ROOT.parent
REVNG       = "revng"
LLVM16_DIS  = DECIPHER_ROOT / "llvm/llvm16/build/bin/llvm-dis"
LLVM16_AS   = DECIPHER_ROOT / "llvm/llvm16/build/bin/llvm-as"

TESTS = [
    "CWE78_OS_Command_Injection__char_file_system_01",
    "CWE78_OS_Command_Injection__char_file_popen_01",
    "CWE78_OS_Command_Injection__char_console_system_01",
    "CWE78_OS_Command_Injection__char_console_popen_01",
    "CWE78_OS_Command_Injection__char_environment_system_01",
]

# ─────────────────────────────────────────────────────────────────────────────
def _ts(): return datetime.now().strftime("%H:%M:%S")
def log(m):    print(f"[{_ts()}] {m}", flush=True)
def log_ok(m): print(f"[{_ts()}]   ✓ {m}", flush=True)
def log_w(m):  print(f"[{_ts()}]   ⚠ {m}", flush=True)
def log_e(m):  print(f"[{_ts()}]   ✗ {m}", file=sys.stderr, flush=True)

def run(cmd, *, logfile=None, timeout=300, check=True):
    cmd = [str(c) for c in cmd]
    env = os.environ.copy()
    if logfile:
        Path(logfile).parent.mkdir(parents=True, exist_ok=True)
        with open(logfile, "w") as fh:
            r = subprocess.run(cmd, stdout=fh, stderr=subprocess.STDOUT,
                               env=env, timeout=timeout)
    else:
        r = subprocess.run(cmd, env=env, timeout=timeout)
    if check and r.returncode not in (0, 2):
        raise RuntimeError(f"rc={r.returncode}: {' '.join(cmd[:4])}")
    return r.returncode

# ─────────────────────────────────────────────────────────────────────────────
def lift(test, work_dir, force):
    ll = work_dir / f"{test}_lifted.ll"
    if ll.exists() and not force:
        log_ok(f"cached {ll.name}")
        return ll
    binary = BUILD_DIR / test
    if not binary.exists():
        log_e(f"binary not found: {binary}"); return None
    resume = work_dir / f"{test}-resume"
    model  = work_dir / f"{test}-model.yml"
    zstd   = work_dir / f"{test}-cleanup.bc.zstd"
    bc     = work_dir / f"{test}-cleanup.bc"
    resume.mkdir(parents=True, exist_ok=True)
    run([REVNG,"analyze","--resume",resume,"revng-initial-auto-analysis",binary,"-o",model])
    run([REVNG,"artifact","--resume",resume,"cleanup-ir",binary,"-o",zstd])
    run(["zstd","-d","-f",str(zstd),"-o",str(bc)])
    run([LLVM16_DIS, bc, "-o", ll])
    log_ok(f"lifted {ll.name}  ({ll.stat().st_size//1024} KB)")
    return ll

def translate(test, lifted_ll, work_dir):
    translated = work_dir / f"{test}_lifted_translated.ll"
    r = subprocess.run(
        [sys.executable, str(TRANSLATE), str(lifted_ll), "-o", str(translated)],
        capture_output=True, text=True)
    print(r.stdout, end="")
    # Convert to BC for SVF
    bc = translated.with_suffix(".bc")
    val = subprocess.run([str(LLVM16_AS), str(translated), "-o", str(bc)],
                         capture_output=True, text=True)
    ok = val.returncode == 0
    log(f"  llvm-as validation: {'PASS ✓' if ok else 'FAIL ✗'}")
    if not ok:
        log_w(val.stderr[:300])
    return (translated, bc) if ok else (translated, None)

# ─────────────────────────────────────────────────────────────────────────────
# SVF saber -leak  (detects popen/fopen handle leaks)
def run_svf_leak(ir_bc, log_path, use16=False):
    saber  = (SVF16_BIN if use16 else SVF15_BIN) / "saber"
    extapi = SVF16_EXT if use16 else SVF15_EXT
    if not saber.exists():
        saber, extapi = SVF15_BIN/"saber", SVF15_EXT
    run([saber, "-leak", f"-extapi={extapi}", str(ir_bc)],
        logfile=log_path, timeout=120, check=False)
    log_ok(f"SVF log: {Path(log_path).stat().st_size//1024} KB")

_NEVERFREE = re.compile(r'NeverFree|PartialLeak', re.I)
_POPEN_LEAK = re.compile(r'popen|fopen', re.I)

def parse_svf_leak(log_path):
    raw = Path(log_path).read_text(errors='replace') if Path(log_path).exists() else ""
    if "Unknown option" in raw[:200]:
        return 0
    leaks = [l for l in raw.splitlines() if _NEVERFREE.search(l)]
    return len(leaks)

# ─────────────────────────────────────────────────────────────────────────────
# Taint tracer — source→sink call-graph reachability
def run_taint_tracer(ir_ll):
    r = subprocess.run(
        [sys.executable, str(TRACER), "--json", str(ir_ll)],
        capture_output=True, text=True, timeout=60)
    if r.returncode == 0 and r.stdout.strip():
        try:
            d = json.loads(r.stdout)
            return d.get("injections", [])
        except json.JSONDecodeError:
            pass
    return []

# ─────────────────────────────────────────────────────────────────────────────
# Report
_HDR = (
    "| Test Case | Baseline<br>SVF Leaks | Lifted<br>SVF Leaks | "
    "Baseline<br>Taint Paths | Pre-Trans<br>Taint Paths | Post-Trans<br>Taint Paths | "
    "Taint Retention |\n"
    "|-----------|---------------------:|-------------------:|"
    "-----------------------:|------------------------:|-------------------------:|"
    "----------------:|\n"
)

def init_report():
    REPORT_FILE.parent.mkdir(parents=True, exist_ok=True)
    REPORT_FILE.write_text(
        "# DeCHIPHER CWE-78 Command Injection Taint Evaluation\n\n"
        f"Generated: {datetime.now().strftime('%Y-%m-%d')}\n\n"
        "## Two-Analysis Strategy\n"
        "- **SVF saber `-leak`**: detects `popen`/`fopen` handle leaks (resource safety)\n"
        "- **taint_tracer.py**: IR call-graph source→sink reachability (command injection)\n\n"
        "### Key Property\n"
        "Pre-translation lifted IR: `dynamic_fgets`/`dynamic_system` not in source/sink sets → **0 taint paths**\n"
        "Post-translation lifted IR: `fgets`/`system` recognised → **paths recovered**\n\n"
        "## Summary Table\n\n" + _HDR
    )

def append_row(test, bsf, lsf, btp, pre_tp, post_tp):
    short = test.replace("CWE78_OS_Command_Injection__char_","").replace("_01","")
    ret = f"{(post_tp/btp*100):.0f}%" if btp > 0 else "N/A"
    row = f"| `{short}` | {bsf} | {lsf} | {btp} | {pre_tp} | {post_tp} | {ret} |\n"
    with REPORT_FILE.open("a") as fh:
        fh.write(row)

# ─────────────────────────────────────────────────────────────────────────────
def parse_args():
    p = argparse.ArgumentParser()
    p.add_argument("--skip-lift", action="store_true")
    p.add_argument("--force",     action="store_true")
    return p.parse_args()

def main():
    args = parse_args()
    log("DeCHIPHER CWE-78 Taint Evaluation Pipeline")
    init_report()

    rows = []

    for test in TESTS:
        print()
        log(f"────── {test} ──────")
        work = RESULTS_DIR / "juliet_taint" / test
        work.mkdir(parents=True, exist_ok=True)

        # ── Lift ──────────────────────────────────────────────────────────────
        lifted_ll = None
        if not args.skip_lift and REVNG.exists():
            try:     lifted_ll = lift(test, work, args.force)
            except Exception as e: log_e(f"lift: {e}")
        else:
            cached = work / f"{test}_lifted.ll"
            if cached.exists():
                log_ok(f"--skip-lift: {cached.name}")
                lifted_ll = cached

        # ── Translate + validate ───────────────────────────────────────────────
        translated_ll = trans_bc = None
        if lifted_ll:
            try:
                translated_ll, trans_bc = translate(test, lifted_ll, work)
            except Exception as e: log_e(f"translate: {e}")

        # ── SVF baseline ──────────────────────────────────────────────────────
        base_bc  = BUILD_DIR / f"{test}_baseline.bc"
        LOG_DIR.mkdir(parents=True, exist_ok=True)
        base_svf = LOG_DIR / f"{test}_baseline_svf.log"
        if base_bc.exists():
            try:     run_svf_leak(base_bc, base_svf, use16=False)
            except Exception as e:
                log_e(f"SVF base: {e}"); base_svf.write_text(f"ERROR: {e}\n")
        bsf = parse_svf_leak(base_svf)

        # ── SVF lifted ────────────────────────────────────────────────────────
        lift_svf = LOG_DIR / f"{test}_lifted_svf.log"
        if trans_bc:
            try:     run_svf_leak(trans_bc, lift_svf, use16=True)
            except Exception as e:
                log_e(f"SVF lifted: {e}"); lift_svf.write_text(f"ERROR: {e}\n")
        lsf = parse_svf_leak(lift_svf)

        # ── Taint tracer — baseline ───────────────────────────────────────────
        base_ir = BUILD_DIR / f"{test}.ll"
        btp = len(run_taint_tracer(base_ir)) if base_ir.exists() else 0

        # ── Taint tracer — pre-translation lifted ─────────────────────────────
        pre_tp = len(run_taint_tracer(lifted_ll)) if lifted_ll else 0

        # ── Taint tracer — post-translation lifted ────────────────────────────
        post_tp = len(run_taint_tracer(translated_ll)) if translated_ll else 0

        ret = f"{(post_tp/btp*100):.0f}%" if btp > 0 else "N/A"
        log(f"  SVF leaks   : baseline={bsf}  lifted={lsf}")
        log(f"  Taint paths : baseline={btp}  pre-trans={pre_tp}  post-trans={post_tp}  retention={ret}")

        append_row(test, bsf, lsf, btp, pre_tp, post_tp)
        rows.append((test, bsf, lsf, btp, pre_tp, post_tp))

    # ── Console summary ────────────────────────────────────────────────────────
    print()
    print("═" * 82)
    print("  CWE-78 TAINT EVALUATION — FINAL RESULTS")
    print("═" * 82)
    print(f"  {'Test Case':<38} {'B-SVF':>5} {'L-SVF':>5} {'B-TP':>4} {'Pre-TP':>6} {'Post-TP':>7} {'Ret':>5}")
    print(f"  {'-'*38} {'-'*5} {'-'*5} {'-'*4} {'-'*6} {'-'*7} {'-'*5}")
    for test, bsf, lsf, btp, pre_tp, post_tp in rows:
        short = test.replace("CWE78_OS_Command_Injection__char_","").replace("_01","")
        ret = f"{(post_tp/btp*100):.0f}%" if btp > 0 else "N/A"
        print(f"  {short:<38} {bsf:>5} {lsf:>5} {btp:>4} {pre_tp:>6} {post_tp:>7} {ret:>5}")
    print("═" * 82)
    print(f"  B-SVF=Baseline SVF leaks  L-SVF=Lifted SVF leaks")
    print(f"  B-TP=Baseline taint paths  Pre-TP=Pre-translation  Post-TP=Post-translation")
    print()
    log(f"Report: {REPORT_FILE}")

if __name__ == "__main__":
    sys.exit(main())
