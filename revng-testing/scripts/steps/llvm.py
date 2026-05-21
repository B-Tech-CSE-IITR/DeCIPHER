"""Steps 6-8 – LLVM verification, instruction naming, mem2reg and configurable checks.

This step runs the existing verify/instnamer/mem2reg sequence and then
optionally executes a configurable set of analysis passes (controlled by
`cfg.run_llvm_analysis` and `cfg.llvm_check_passes`). Results are written to
`cfg.llvm_cfg_dir` as textual outputs and a small JSON summary.
"""

from __future__ import annotations

from ..config import TestConfig
from ..pipeline import Step
import json
import re
from ..utils import ensure_dir, log, read_text, remove_if_exists, run, write_text


class LlvmAnalysisStep(Step):
    name = "LLVM analysis (verify / CFG checks)"

    def run(self, cfg: TestConfig) -> None:
        if not cfg.run_llvm_analysis:
            log("LLVM analysis checks are disabled for this run. Skipping.")
            return

        log("Verifying bitcode...")
        run([cfg.opt, "-passes=verify", cfg.revng_cleanup_ir_bc, "-o", "/dev/null"])

        # Run only the validation-oriented LLVM analyses that are relevant to
        # lifted IR correctness. These operate on the raw lifted IR, before any
        # canonicalization such as mem2reg.
        ensure_dir(cfg.llvm_cfg_dir)
        basename = cfg.test_name
        analysis_out = cfg.llvm_cfg_dir / f"{basename}.analysis.txt"

        log("Running configured analysis checks on lifted IR...")
        run(
            [
                cfg.opt,
                f"-passes={cfg.llvm_check_passes}",
                "-disable-output",
                cfg.revng_cleanup_ir_bc,
            ]
        )
        write_text(
            analysis_out,
            f"passes={cfg.llvm_check_passes}\ninput={cfg.revng_cleanup_ir_bc}\n",
        )

        log("Naming anonymous instructions...")
        run(
            [
                cfg.opt,
                "-passes=instnamer",
                cfg.revng_cleanup_ir_bc,
                "-S",
                "-o",
                cfg.llvm_instnamer_ll,
            ]
        )

        log("Running mem2reg optimisation...")
        run(
            [
                cfg.opt,
                "-passes=mem2reg",
                cfg.revng_cleanup_ir_bc,
                "-o",
                cfg.llvm_mem2reg_bc,
            ]
        )

        # ── Simple metrics derived from the lifted IR ─────────
        text = read_text(cfg.revng_cleanup_ir_ll)
        func_count = sum(1 for l in text.splitlines() if l.startswith("define "))
        inst_count = sum(1 for l in text.splitlines() if re.match(r"^\s*%[0-9]+\s*=", l))

        summary = {
            "test": cfg.test_name,
            "functions": func_count,
            "instructions_estimate": inst_count,
            "passes": cfg.llvm_check_passes,
            "analysis_file": str(analysis_out),
            "input_ir": str(cfg.revng_cleanup_ir_bc),
        }
        write_text(cfg.llvm_cfg_dir / "summary.json", json.dumps(summary, indent=2))

    def clean(self, cfg: TestConfig) -> None:
        remove_if_exists(cfg.llvm_mem2reg_bc)
        remove_if_exists(cfg.llvm_instnamer_ll)
        remove_if_exists(cfg.compile_source_ir)
