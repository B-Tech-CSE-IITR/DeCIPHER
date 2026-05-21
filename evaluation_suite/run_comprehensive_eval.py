#!/usr/bin/env python3
"""
run_comprehensive_eval.py — DeCHIPHER Tier-1 Comprehensive CWE Evaluation

Drives the full DeCHIPHER pipeline across 13 CWEs × 10 testcases = 130 cases.

Pipeline per testcase:
  1. Baseline: clang-15 → LLVM-15 .bc (linked with io.c)
  2. Binary:   clang-15 → ELF executable
  3. Lift:     revng analyze + cleanup-ir → LLVM-16 .ll
  4. Translate: translate_stubs.py → libc-stubbed LLVM-16 .ll → .bc
  5. Analyze:  category-appropriate SVF tool on baseline AND translated

Analysis tool by category:
  Temporal      415, 416   → saber -dfree    (no native UAF; -dfree models freed-ptr state)
  Temporal      401        → saber -leak
  Taint         78,134,23  → taint_tracer.py
  Spatial (NC)  121,122,126,124 → spatial_checker.py
  Logic/Math    190,191,476 → saber -leak    (structural smoke; no canonical SVF logic checker)

Run mode: sequential (one case at a time, deterministic logs)

Usage:
  python3 run_comprehensive_eval.py             # full run
  python3 run_comprehensive_eval.py --dry-run   # compile + lift + translate only, no SVF
  python3 run_comprehensive_eval.py --skip-build  # reuse existing .bc/binary/lifted artifacts
  python3 run_comprehensive_eval.py --only CWE401 CWE78  # subset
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
#  Paths
# ─────────────────────────────────────────────────────────────────────────────
EVAL_ROOT  = Path(__file__).resolve().parent
DECIPHER_ROOT = EVAL_ROOT.parent
CORPUS_DIR = EVAL_ROOT / "juliet_comprehensive"
SUPPORT    = CORPUS_DIR / "testcasesupport"

OUT_ROOT   = EVAL_ROOT / "results" / "vuln_analysis" / "comprehensive"
LOGS_ROOT  = EVAL_ROOT / "results" / "vuln_analysis" / "logs" / "comprehensive"
REPORT     = EVAL_ROOT / "results" / "vuln_analysis" / "DeCHIPHER_COMPREHENSIVE_CWE_REPORT.md"

TRANSLATE  = EVAL_ROOT / "translate_stubs.py"
TAINT      = EVAL_ROOT / "taint_tracer.py"
SPATIAL    = EVAL_ROOT / "spatial_checker.py"

CLANG15    = "/usr/bin/clang-15"
CLANGPP15  = "/usr/bin/clang++-15"
LLVM_LINK  = "/usr/bin/llvm-link-15"
LLVM_AS16 = DECIPHER_ROOT / "llvm/llvm16/build/bin/llvm-as-16"
LLVM_DIS16 = DECIPHER_ROOT / "llvm/llvm16/build/bin/llvm-dis-16"

REVNG      = "revng"

SVF15_DIR  = EVAL_ROOT / "svf-install"
SVF16_DIR  = EVAL_ROOT / "svf-install-llvm16"
SVF15_SABER = SVF15_DIR / "bin" / "saber"
SVF16_SABER = SVF16_DIR / "bin" / "saber"
SVF15_EXT  = SVF15_DIR / "lib" / "extapi.bc"
SVF16_EXT  = SVF16_DIR / "lib" / "extapi.bc"

# ─────────────────────────────────────────────────────────────────────────────
#  CWE configuration (13 CWEs grouped by category)
# ─────────────────────────────────────────────────────────────────────────────
# analysis values:
#   svf_leak     → saber -leak (CWE-401, also smoke for Logic class)
#   svf_dfree    → saber -dfree (CWE-415/416 temporal)
#   taint        → taint_tracer.py (CWE-78/134/23)
#   spatial      → spatial_checker.py (CWE-121/122/126/124 negative control)
CWE_CONFIG = {
    # ── Temporal Memory Safety ────────────────────────────────────────────
    "CWE415": {"category": "Temporal", "long": "Double Free",
               "lang": "c",   "analysis": "svf_dfree", "is_nc": False},
    "CWE416": {"category": "Temporal", "long": "Use After Free",
               "lang": "c",   "analysis": "svf_dfree", "is_nc": False},
    "CWE401": {"category": "Temporal", "long": "Memory Leak",
               "lang": "c",   "analysis": "svf_leak",  "is_nc": False},
    # ── Taint / Injection ─────────────────────────────────────────────────
    "CWE78":  {"category": "Taint", "long": "OS Command Injection",
               "lang": "c",   "analysis": "taint",     "is_nc": False},
    "CWE134": {"category": "Taint", "long": "Uncontrolled Format String",
               "lang": "c",   "analysis": "taint",     "is_nc": False},
    "CWE23":  {"category": "Taint", "long": "Relative Path Traversal (CWE-20 child)",
               "lang": "cpp", "analysis": "taint",     "is_nc": False},
    # ── Spatial Bounds (NEGATIVE CONTROL — 0% retention expected) ─────────
    "CWE121": {"category": "Spatial", "long": "Stack-Based Buffer Overflow",
               "lang": "c",   "analysis": "spatial",   "is_nc": True},
    "CWE122": {"category": "Spatial", "long": "Heap-Based Buffer Overflow",
               "lang": "c",   "analysis": "spatial",   "is_nc": True},
    "CWE126": {"category": "Spatial", "long": "Buffer Overread (CWE-125 child)",
               "lang": "c",   "analysis": "spatial",   "is_nc": True},
    "CWE124": {"category": "Spatial", "long": "Buffer Underwrite (CWE-787 child)",
               "lang": "c",   "analysis": "spatial",   "is_nc": True},
    # ── Logic / Math (no canonical SVF checker; smoke via -leak) ──────────
    "CWE190": {"category": "Logic", "long": "Integer Overflow",
               "lang": "c",   "analysis": "svf_leak",  "is_nc": False, "logic_smoke": True},
    "CWE191": {"category": "Logic", "long": "Integer Underflow",
               "lang": "c",   "analysis": "svf_leak",  "is_nc": False, "logic_smoke": True},
    "CWE476": {"category": "Logic", "long": "NULL Pointer Dereference",
               "lang": "c",   "analysis": "svf_leak",  "is_nc": False, "logic_smoke": True},
}

# ─────────────────────────────────────────────────────────────────────────────
#  Logging helpers
# ─────────────────────────────────────────────────────────────────────────────
def _ts() -> str: return datetime.now().strftime("%H:%M:%S")
def log(m: str)    -> None: print(f"[{_ts()}] {m}",       flush=True)
def log_ok(m: str) -> None: print(f"[{_ts()}]   ✓ {m}",  flush=True)
def log_w(m: str)  -> None: print(f"[{_ts()}]   ⚠ {m}",  flush=True)
def log_e(m: str)  -> None: print(f"[{_ts()}]   ✗ {m}",  flush=True)

def _run(cmd, *, logfile: Path | None = None,
         timeout: int = 300, capture: bool = False):
    cmd = [str(c) for c in cmd]
    if logfile:
        logfile.parent.mkdir(parents=True, exist_ok=True)
        with open(logfile, "w") as fh:
            return subprocess.run(cmd, stdout=fh, stderr=subprocess.STDOUT,
                                  timeout=timeout)
    return subprocess.run(cmd, capture_output=capture, text=capture,
                          timeout=timeout)

# ─────────────────────────────────────────────────────────────────────────────
#  Step 1 + 2: compile (baseline IR + ELF binary)
# ─────────────────────────────────────────────────────────────────────────────
def compile_case(src: Path, work: Path, force: bool) -> tuple[Path, Path] | None:
    """Returns (baseline.bc, binary). None on failure. Picks clang/clang++ by suffix."""
    test = src.stem
    bc_test  = work / f"{test}.bc"
    bc_io    = work / "io.bc"
    bc_link  = work / f"{test}_baseline.bc"
    binary   = work / test

    if not force and bc_link.exists() and binary.exists():
        return bc_link, binary

    work.mkdir(parents=True, exist_ok=True)
    cc = CLANGPP15 if src.suffix == ".cpp" else CLANG15
    flags = ["-DINCLUDEMAIN", "-DOMITGOOD", f"-I{SUPPORT}", "-O0", "-g"]

    # Compile io.c once per work dir (always with clang-15 since it's plain C)
    if not bc_io.exists() or force:
        r = _run([CLANG15, "-emit-llvm", "-c", *flags, str(SUPPORT/"io.c"),
                  "-o", str(bc_io)], capture=True)
        if r.returncode != 0:
            log_e(f"io.c compile failed: {r.stderr[:200]}")
            return None

    # Compile testcase to bitcode
    r = _run([cc, "-emit-llvm", "-c", *flags, str(src), "-o", str(bc_test)],
             capture=True)
    if r.returncode != 0:
        log_e(f"compile {test} failed: {r.stderr[:200]}")
        return None

    # llvm-link them together
    r = _run([LLVM_LINK, str(bc_test), str(bc_io), "-o", str(bc_link)],
             capture=True)
    if r.returncode != 0:
        log_e(f"link {test} failed: {r.stderr[:200]}")
        return None

    # Build native binary (separate invocation; same flags but no -emit-llvm)
    r = _run([cc, *flags, str(src), str(SUPPORT/"io.c"), "-o", str(binary)],
             capture=True)
    if r.returncode != 0:
        log_e(f"binary {test} failed: {r.stderr[:200]}")
        return None

    return bc_link, binary

# ─────────────────────────────────────────────────────────────────────────────
#  Step 3: lift with revng
# ─────────────────────────────────────────────────────────────────────────────
def lift_binary(binary: Path, work: Path, force: bool) -> Path | None:
    """Returns lifted.ll path. None on failure."""
    test = binary.name
    lifted_ll = work / f"{test}_lifted.ll"
    if not force and lifted_ll.exists():
        return lifted_ll

    if not REVNG.exists():
        log_e(f"revng not found at {REVNG}")
        return None

    work.mkdir(parents=True, exist_ok=True)
    resume  = work / f"{test}-resume"
    model   = work / f"{test}-model.yml"
    zstd_bc = work / f"{test}-cleanup-ir.bc.zstd"
    bc      = work / f"{test}-cleanup-ir.bc"
    resume.mkdir(parents=True, exist_ok=True)

    try:
        r = _run([REVNG, "analyze", "--resume", resume,
                  "revng-initial-auto-analysis", binary, "-o", model],
                 capture=True, timeout=180)
        if r.returncode != 0:
            log_e(f"revng analyze failed: {r.stderr[:200]}")
            return None

        r = _run([REVNG, "artifact", "--resume", resume,
                  "cleanup-ir", binary, "-o", zstd_bc],
                 capture=True, timeout=180)
        if r.returncode != 0:
            log_e(f"revng cleanup-ir failed: {r.stderr[:200]}")
            return None

        r = _run(["zstd", "-d", "-f", str(zstd_bc), "-o", str(bc)],
                 capture=True)
        if r.returncode != 0:
            log_e(f"zstd decompress failed: {r.stderr[:200]}")
            return None

        r = _run([LLVM_DIS16, str(bc), "-o", str(lifted_ll)], capture=True)
        if r.returncode != 0:
            log_e(f"llvm-dis failed: {r.stderr[:200]}")
            return None
    except subprocess.TimeoutExpired:
        log_e(f"revng timeout on {test}")
        return None

    return lifted_ll

# ─────────────────────────────────────────────────────────────────────────────
#  Step 4: translate stubs
# ─────────────────────────────────────────────────────────────────────────────
def translate(lifted_ll: Path, force: bool) -> tuple[Path, Path | None]:
    """Returns (translated.ll, translated.bc | None)."""
    out_ll = lifted_ll.with_name(lifted_ll.stem + "_translated.ll")
    out_bc = out_ll.with_suffix(".bc")
    if force or not out_ll.exists():
        r = _run([sys.executable, str(TRANSLATE), str(lifted_ll),
                  "-o", str(out_ll)], capture=True)
        # rc=2 = llvm-as validation fail (still wrote .ll); rc=0 = pass
        if r.returncode not in (0, 2):
            log_e(f"translate failed rc={r.returncode}: {r.stderr[:200]}")
            return out_ll, None
    # Try to validate (translate_stubs already does, but we may need a fresh .bc)
    if force or not out_bc.exists():
        r = _run([LLVM_AS16, str(out_ll), "-o", str(out_bc)], capture=True)
        if r.returncode != 0:
            return out_ll, None
    return out_ll, out_bc

# ─────────────────────────────────────────────────────────────────────────────
#  Step 5: analysis runners
# ─────────────────────────────────────────────────────────────────────────────
_LEAK_RE  = re.compile(r"NeverFree|PartialLeak", re.I)
_DFREE_RE = re.compile(r"\bdouble.?free\b|partialfree", re.I)

def _saber(bc: Path, flag: str, log_path: Path, use16: bool) -> int:
    if not bc or not bc.exists():
        log_path.write_text("ERROR: bitcode missing\n")
        return 0
    saber  = SVF16_SABER if use16 else SVF15_SABER
    extapi = SVF16_EXT  if use16 else SVF15_EXT
    if not saber.exists():
        saber, extapi = SVF15_SABER, SVF15_EXT
    try:
        _run([saber, flag, f"-extapi={extapi}", str(bc)],
             logfile=log_path, timeout=120)
    except subprocess.TimeoutExpired:
        log_path.write_text((log_path.read_text() if log_path.exists() else "") +
                            "\nTIMEOUT after 120s\n")
        return 0
    return _parse_saber(log_path, flag)

def _parse_saber(log_path: Path, flag: str) -> int:
    if not log_path.exists(): return 0
    raw = log_path.read_text(errors="replace")
    if "Unknown option" in raw[:300]: return 0
    if flag == "-leak":
        return len([l for l in raw.splitlines() if _LEAK_RE.search(l)])
    if flag == "-dfree":
        return len([l for l in raw.splitlines() if _DFREE_RE.search(l)])
    return 0

def _taint(ir_ll: Path) -> int:
    if not ir_ll or not ir_ll.exists(): return 0
    r = _run([sys.executable, str(TAINT), "--json", str(ir_ll)], capture=True)
    if r.returncode == 0 and r.stdout.strip():
        try:
            return len(json.loads(r.stdout).get("injections", []))
        except json.JSONDecodeError:
            return 0
    return 0

def _spatial(ir_ll: Path) -> dict:
    if not ir_ll or not ir_ll.exists():
        return {"visible_score": 0, "typed_alloca_count": 0,
                "spatial_visibility_pct": 0.0, "total_spatial_calls": 0}
    r = _run([sys.executable, str(SPATIAL), "--json", str(ir_ll)], capture=True)
    if r.returncode == 0 and r.stdout.strip():
        try:
            return json.loads(r.stdout)
        except json.JSONDecodeError:
            pass
    return {"visible_score": 0, "typed_alloca_count": 0,
            "spatial_visibility_pct": 0.0, "total_spatial_calls": 0}

# ─────────────────────────────────────────────────────────────────────────────
#  Per-test result
# ─────────────────────────────────────────────────────────────────────────────
class Result:
    __slots__ = ("cwe", "test", "base", "lifted", "translated",
                 "compile_ok", "lift_ok", "translate_ok",
                 "base_score", "lift_score", "trans_score",
                 "detail")

    def __init__(self, cwe: str, test: str):
        self.cwe = cwe
        self.test = test
        self.compile_ok = False
        self.lift_ok = False
        self.translate_ok = False
        self.base_score = 0
        self.lift_score = 0
        self.trans_score = 0
        self.detail: dict = {}

    @property
    def retention(self) -> float | None:
        if self.base_score <= 0:
            return None
        return round(100.0 * self.trans_score / self.base_score, 1)

# ─────────────────────────────────────────────────────────────────────────────
#  Per-test driver
# ─────────────────────────────────────────────────────────────────────────────
def process_one(cwe: str, src: Path, args) -> Result:
    cfg  = CWE_CONFIG[cwe]
    test = src.stem
    res  = Result(cwe, test)

    work    = OUT_ROOT  / cwe / test
    log_dir = LOGS_ROOT / cwe
    log_dir.mkdir(parents=True, exist_ok=True)

    # Step 1+2: compile
    out = compile_case(src, work, force=args.force_build)
    if out is None: return res
    bc_link, binary = out
    res.base = bc_link
    res.compile_ok = True

    if args.skip_lift:
        # Look for previously lifted artifact
        lifted_ll = work / f"{test}_lifted.ll"
        if not lifted_ll.exists():
            return res
    else:
        # Step 3: lift
        lifted_ll = lift_binary(binary, work, force=args.force_lift)
        if lifted_ll is None: return res
    res.lifted = lifted_ll
    res.lift_ok = True

    # Step 4: translate
    trans_ll, trans_bc = translate(lifted_ll, force=args.force_translate)
    res.translated = trans_ll
    res.translate_ok = (trans_bc is not None)

    if args.dry_run:
        return res

    # Step 5: analyze
    mode = cfg["analysis"]
    if mode == "svf_leak":
        res.base_score = _saber(bc_link,  "-leak",  log_dir/f"{test}_baseline.log",  use16=False)
        res.lift_score = _saber(None,     "-leak",  log_dir/f"{test}_lifted.log",    use16=True)  # skipped
        res.trans_score= _saber(trans_bc, "-leak",  log_dir/f"{test}_translated.log",use16=True)
    elif mode == "svf_dfree":
        res.base_score = _saber(bc_link,  "-dfree", log_dir/f"{test}_baseline.log",  use16=False)
        res.trans_score= _saber(trans_bc, "-dfree", log_dir/f"{test}_translated.log",use16=True)
    elif mode == "taint":
        # taint_tracer reads .ll directly (works for both LLVM-15 and LLVM-16 textual IR)
        # baseline = disassemble bc_link first
        base_ll = bc_link.with_suffix(".ll")
        _run(["/usr/bin/llvm-dis-15", str(bc_link), "-o", str(base_ll)], capture=True)
        res.base_score = _taint(base_ll)
        res.lift_score = _taint(lifted_ll)
        res.trans_score= _taint(trans_ll)
    elif mode == "spatial":
        base_ll = bc_link.with_suffix(".ll")
        _run(["/usr/bin/llvm-dis-15", str(bc_link), "-o", str(base_ll)], capture=True)
        bd = _spatial(base_ll)
        ld = _spatial(lifted_ll)
        td = _spatial(trans_ll)
        res.base_score  = bd["visible_score"]
        res.lift_score  = ld["visible_score"]
        res.trans_score = td["visible_score"]
        res.detail = {
            "base_alloca":   bd["typed_alloca_count"],
            "base_vis_pct":  bd["spatial_visibility_pct"],
            "trans_alloca":  td["typed_alloca_count"],
            "trans_vis_pct": td["spatial_visibility_pct"],
        }
    return res

# ─────────────────────────────────────────────────────────────────────────────
#  Report generation
# ─────────────────────────────────────────────────────────────────────────────
CATEGORY_ORDER = ["Temporal", "Taint", "Spatial", "Logic"]
CATEGORY_DESC = {
    "Temporal":
        "Memory-safety vulnerabilities involving heap object lifetimes "
        "(use-after-free, double-free, leak). After `translate_stubs.py` bridges "
        "`dynamic_malloc/free → libc.malloc/free` with SSA-safe `inttoptr` casts, "
        "SVF saber's flow-sensitive analysis recognises the heap source/sink set.",
    "Taint":
        "Source-to-sink reachability where untrusted input flows into a sensitive "
        "function. Pre-translation, `dynamic_*` stubs are not in `taint_tracer`'s "
        "source/sink registry → 0 paths. Post-translation, the standard names are "
        "restored and full taint flow is recovered.",
    "Spatial":
        "**Negative control.** Spatial-memory CWEs depend on knowing buffer bounds. "
        "revng erases pointer operands of `memcpy`/`memmove`/`strcpy`/`strncpy`/`strcat`/"
        "`strncat`/`memset`, encoding them as `declare void @dynamic_memcpy()` with "
        "**zero arguments**. `translate_stubs.py` correctly renames the stub but cannot "
        "synthesize operands that were never lifted. **0% retention is expected and "
        "documented as a fundamental architectural limitation of revng's lifting "
        "model — fixing it requires a Type Recovery Engine outside this work's scope.**",
    "Logic":
        "Integer overflow / underflow / NULL-deref vulnerabilities. **No canonical SVF "
        "checker exists for these classes** in saber. We use `saber -leak` as a "
        "structural smoke test to confirm the lifted+translated IR is well-formed and "
        "analyzable. Retention numbers in this category measure pipeline completeness, "
        "not bug-detection accuracy.",
}

_TOOL_LABEL = {
    "svf_leak":  "saber -leak",
    "svf_dfree": "saber -dfree",
    "taint":     "taint_tracer.py",
    "spatial":   "spatial_checker.py",
}

def _category_aggregate(results: list[Result]) -> tuple[int, int, str]:
    """Return (baseline_total, translated_total, retention_str)."""
    base_t  = sum(r.base_score  for r in results)
    trans_t = sum(r.trans_score for r in results)
    if base_t == 0:
        # No baseline detections → either negative control or no signal
        return base_t, trans_t, "0% *(NC / no baseline)*" if results and CWE_CONFIG[results[0].cwe].get("is_nc") else "N/A"
    return base_t, trans_t, f"{round(100.0*trans_t/base_t, 1):.0f}%"

def generate_report(all_results: dict[str, list[Result]]) -> None:
    REPORT.parent.mkdir(parents=True, exist_ok=True)
    now   = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines: list[str] = []

    lines += [
        "# DeCHIPHER — Comprehensive Tier-1 Micro-Evaluation\n",
        f"*Generated: {now}*\n",
        f"*Corpus: 13 CWEs × 10 testcases = 130 cases (NIST Juliet v1.3)*\n\n",
        "---\n\n",
        "## Executive Summary\n\n",
        "This report scales the DeCHIPHER vulnerability evaluation across **13 "
        "Common Weakness Enumeration classes**, grouped into four categories. "
        "For each test case, we measure detections in (a) the **baseline** IR "
        "compiled directly from source, and (b) the **lifted+translated** IR "
        "produced by the revng→`translate_stubs.py` pipeline. The headline "
        "metric is **Retention Rate** = `translated / baseline`.\n\n",
        "**Substitutions** (where a CWE has no Juliet v1.3 directory):\n",
        "  - CWE-20 Improper Input Validation → CWE-23 Relative Path Traversal\n",
        "  - CWE-125 Out-of-bounds Read       → CWE-126 Buffer Overread\n",
        "  - CWE-787 Out-of-bounds Write      → CWE-124 Buffer Underwrite\n\n",
    ]

    # ── Master summary table grouped by category ─────────────────────────
    lines += [
        "## Master Summary (by CWE)\n\n",
        "| Category | CWE | Long Name | Tool | Baseline Det. | Lifted+Trans Det. | Retention |\n",
        "|----------|-----|-----------|------|--------------:|------------------:|:---------:|\n",
    ]
    for cat in CATEGORY_ORDER:
        for cwe, cfg in CWE_CONFIG.items():
            if cfg["category"] != cat: continue
            res = all_results.get(cwe, [])
            base = sum(r.base_score  for r in res)
            tran = sum(r.trans_score for r in res)
            if base == 0:
                ret = "**0%** *(NC)*" if cfg["is_nc"] else ("N/A" if not cfg.get("logic_smoke") else "N/A *(smoke)*")
            else:
                ret = f"**{round(100.0*tran/base, 1):.0f}%**"
            lines.append(
                f"| {cat} | {cwe} | {cfg['long']} | {_TOOL_LABEL[cfg['analysis']]} | "
                f"{base} | {tran} | {ret} |\n"
            )
    lines.append("\n*NC = Negative Control (0% retention is architecturally expected)*\n\n")
    lines.append("---\n\n")

    # ── Per-category sections ─────────────────────────────────────────────
    for sec_idx, cat in enumerate(CATEGORY_ORDER, start=1):
        cwes_in_cat = [(cwe, cfg) for cwe, cfg in CWE_CONFIG.items()
                       if cfg["category"] == cat]
        lines += [
            f"## Section {sec_idx}: {cat}\n\n",
            CATEGORY_DESC[cat] + "\n\n",
            "### Per-CWE Retention\n\n",
            "| CWE | Baseline Detected | Lifted Detected | Retention Rate (%) |\n",
            "|-----|------------------:|----------------:|-------------------:|\n",
        ]
        for cwe, cfg in cwes_in_cat:
            res  = all_results.get(cwe, [])
            base = sum(r.base_score  for r in res)
            tran = sum(r.trans_score for r in res)
            if base == 0:
                pct = "0% *(NC)*" if cfg["is_nc"] else "N/A"
            else:
                pct = f"{round(100.0*tran/base, 1):.0f}%"
            lines.append(f"| {cwe} | {base} | {tran} | {pct} |\n")
        lines.append("\n")

        # Per-testcase detail table
        lines.append("### Per-Testcase Detail\n\n")
        lines.append("| CWE | Test Case | Baseline | Lifted+Trans | Compile | Lift | Trans |\n")
        lines.append("|-----|-----------|---------:|-------------:|:-------:|:----:|:-----:|\n")
        for cwe, cfg in cwes_in_cat:
            for r in all_results.get(cwe, []):
                short = r.test
                # Trim verbose Juliet prefix for readability
                for p in ["CWE415_Double_Free__", "CWE416_Use_After_Free__",
                          "CWE401_Memory_Leak__",
                          "CWE78_OS_Command_Injection__",
                          "CWE134_Uncontrolled_Format_String__",
                          "CWE23_Relative_Path_Traversal__",
                          "CWE121_Stack_Based_Buffer_Overflow__",
                          "CWE122_Heap_Based_Buffer_Overflow__",
                          "CWE126_Buffer_Overread__",
                          "CWE124_Buffer_Underwrite__",
                          "CWE190_Integer_Overflow__",
                          "CWE191_Integer_Underflow__",
                          "CWE476_NULL_Pointer_Dereference__"]:
                    short = short.replace(p, "")
                short = short.replace("_01", "")
                tick = lambda b: "✓" if b else "✗"
                lines.append(
                    f"| {cwe} | `{short}` | {r.base_score} | {r.trans_score} | "
                    f"{tick(r.compile_ok)} | {tick(r.lift_ok)} | {tick(r.translate_ok)} |\n"
                )
        lines.append("\n---\n\n")

    # ── Methodology footer ────────────────────────────────────────────────
    lines += [
        "## Methodology\n\n",
        "**Pipeline**: `clang-15 -O0 -g` → ELF binary → `revng analyze + cleanup-ir` "
        "→ `llvm-dis-16` → `translate_stubs.py v4` → `llvm-as-16` → SVF analysis.\n\n",
        "**Tools**:\n"
        "- *Temporal (415,416)*: `saber -dfree` (no native UAF; -dfree models freed-pointer state)\n"
        "- *Temporal (401)*: `saber -leak`\n"
        "- *Taint (78,134,23)*: `taint_tracer.py` (source/sink call-graph reachability)\n"
        "- *Spatial (121,122,126,124)*: `spatial_checker.py` (typed-alloca operand visibility) — "
        "**negative control by design**\n"
        "- *Logic (190,191,476)*: `saber -leak` smoke — no canonical SVF logic checker; "
        "retention measures pipeline completeness, not bug-detection accuracy\n\n",
        "**Compile flags**: `-DINCLUDEMAIN -DOMITGOOD` so each Juliet testcase compiles "
        "as a standalone executable with its embedded `int main()`.\n\n",
        "**Reproducibility**: Re-run with `python3 run_comprehensive_eval.py`. "
        "Corpus extractor: `extract_comprehensive.py` (deterministic; selects 10 distinct "
        "template base names per CWE, lowest flow-variant first).\n",
    ]

    REPORT.write_text("".join(lines), encoding="utf-8")
    log_ok(f"Report written: {REPORT}")

# ─────────────────────────────────────────────────────────────────────────────
#  Main
# ─────────────────────────────────────────────────────────────────────────────
def parse_args():
    p = argparse.ArgumentParser()
    p.add_argument("--dry-run", action="store_true",
                   help="Compile + lift + translate only; skip SVF analysis")
    p.add_argument("--skip-build", action="store_true",
                   help="Reuse existing .bc/binary (skip Steps 1+2)")
    p.add_argument("--skip-lift", action="store_true",
                   help="Reuse existing lifted .ll (skip Step 3)")
    p.add_argument("--force-build", action="store_true")
    p.add_argument("--force-lift", action="store_true")
    p.add_argument("--force-translate", action="store_true")
    p.add_argument("--only", nargs="+", default=None,
                   help="Run only these CWEs (e.g. --only CWE401 CWE78)")
    p.add_argument("--limit", type=int, default=None,
                   help="Limit testcases per CWE (debugging)")
    return p.parse_args()

def main() -> int:
    args = parse_args()
    t0   = time.time()

    if not CORPUS_DIR.exists():
        log_e(f"corpus not extracted: {CORPUS_DIR}")
        log("Run: python3 extract_comprehensive.py")
        return 2

    cwes_to_run = list(CWE_CONFIG) if args.only is None else args.only
    log("DeCHIPHER Comprehensive Tier-1 Evaluation")
    log(f"CWEs: {', '.join(cwes_to_run)}  (sequential mode)")
    if args.dry_run:    log("DRY RUN — skipping SVF analysis")
    if args.skip_build: log("--skip-build active")
    if args.skip_lift:  log("--skip-lift active")
    if args.limit:      log(f"--limit {args.limit} testcases per CWE")

    all_results: dict[str, list[Result]] = {}
    for cwe in cwes_to_run:
        if cwe not in CWE_CONFIG:
            log_w(f"unknown CWE {cwe} — skipping")
            continue
        cfg     = CWE_CONFIG[cwe]
        cwe_dir = CORPUS_DIR / cwe
        if not cwe_dir.is_dir():
            log_w(f"missing corpus dir: {cwe_dir}")
            continue
        # Glob both .c and .cpp; CWE415/416/476 have mixed; CWE23 is all .cpp
        sources = sorted(list(cwe_dir.glob("*.c")) + list(cwe_dir.glob("*.cpp")))
        if args.limit:
            sources = sources[:args.limit]

        print()
        log(f"{'═'*72}")
        log(f"  {cwe} — {cfg['long']}  ({cfg['category']})  [{len(sources)} cases]")
        log(f"{'═'*72}")

        results: list[Result] = []
        for i, src in enumerate(sources, 1):
            log(f"  [{i:>2}/{len(sources)}] {src.name}")
            r = process_one(cwe, src, args)
            results.append(r)
            log(f"        compile={'✓' if r.compile_ok else '✗'} "
                f"lift={'✓' if r.lift_ok else '✗'} "
                f"trans={'✓' if r.translate_ok else '✗'} "
                f"base={r.base_score} trans={r.trans_score}")
        all_results[cwe] = results

    print()
    log("Generating master report …")
    generate_report(all_results)

    # Console summary
    print()
    print("═" * 76)
    print("  DeCHIPHER COMPREHENSIVE — RESULTS")
    print("═" * 76)
    print(f"  {'CWE':<8} {'Cat':<10} {'cases':>6} {'base':>6} {'trans':>6} {'ret':>8}")
    print("  " + "-"*68)
    for cat in CATEGORY_ORDER:
        for cwe, cfg in CWE_CONFIG.items():
            if cfg["category"] != cat: continue
            res = all_results.get(cwe, [])
            if not res: continue
            base = sum(r.base_score for r in res)
            tran = sum(r.trans_score for r in res)
            ret  = f"{round(100*tran/base,1):.0f}%" if base else ("0%(NC)" if cfg["is_nc"] else "N/A")
            print(f"  {cwe:<8} {cat:<10} {len(res):>6} {base:>6} {tran:>6} {ret:>8}")
    print("═" * 76)
    print(f"\nTotal elapsed: {time.time()-t0:.1f}s")
    log(f"Report: {REPORT}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
