"""Steps revng – Run rev.ng analysis and extract the LLVM IR."""

from __future__ import annotations

from ..config import TestConfig
from ..pipeline import Step
from ..utils import ensure_dir, log, remove_if_exists, run


class RevngStep(Step):
    name = "Rev.ng analysis → IR"

    def run(self, cfg: TestConfig) -> None:

        # Run rev.ng initial analysis
        log("Running rev.ng analysis...")
        run(
            [
                cfg.revng_bin,
                "analyze",
                "--resume",
                cfg.revng_resume_dir,
                "revng-initial-auto-analysis",
                cfg.binary,
                "-o",
                cfg.revng_model,
            ]
        )

        # Generate cleanup-ir artefact
        log("Generating cleanup-ir artefact...")
        run(
            [
                cfg.revng_bin,
                "artifact",
                # "--debug-names", # this has bugs
                "--resume",
                cfg.revng_resume_dir,
                "cleanup-ir",
                cfg.binary,
                "-o",
                cfg.revng_cleanup_ir_zstd,
            ]
        )

        # Decompress .zstd → .bc
        log("Decompressing bitcode...")
        run(["zstd", "-d", cfg.revng_cleanup_ir_zstd, "-o", cfg.revng_cleanup_ir_bc])

        # Disassemble .bc → .ll
        log("Disassembling bitcode → IR...")
        run([cfg.llvm_dis, cfg.revng_cleanup_ir_bc, "-o", cfg.revng_cleanup_ir_ll])
        
        
        # revng recompilable artefact : emit-recompilable-archive
        log("Generating revng recompilable artefact...")
        run(
            [
                cfg.revng_bin,
                "artifact",
                "--resume",
                cfg.revng_resume_dir,
                "emit-recompilable-archive",
                cfg.binary,
                "-o",
                cfg.revng_recompilable_archive,
            ]
        )
        
        # extract the recompilable archive
        log("Extracting revng recompilable artefact...")
        ensure_dir(cfg.revng_recompilable_archive_dir)
        run(["tar", "-xzf", cfg.revng_recompilable_archive, "-C", cfg.revng_recompilable_archive_dir])
        
        # emit c
        log("Emitting C code from revng recompilable artefact...")
        run(
            [
                cfg.revng_bin,
                "artifact",
                "--resume",
                cfg.revng_resume_dir,
                "emit-c",
                cfg.binary,
                "-o",
                cfg.revng_emit_c_archive,
            ]
        )
        
        log("Extracting revng emit-c artefact...")
        ensure_dir(cfg.revng_emit_c_archive_dir)
        run(["tar", "-xzf", cfg.revng_emit_c_archive, "-C", cfg.revng_emit_c_archive_dir])

    def clean(self, cfg: TestConfig) -> None:
        remove_if_exists(cfg.revng_cleanup_ir_zstd)
        remove_if_exists(cfg.revng_cleanup_ir_bc)
        remove_if_exists(cfg.revng_cleanup_ir_ll)
        remove_if_exists(cfg.revng_recompilable_archive)
