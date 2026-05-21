"""Compile recipe for C sources."""

from __future__ import annotations

from typing import TYPE_CHECKING

from ...utils import log, remove_if_exists, run
from .helpers import find_single_source

if TYPE_CHECKING:
    from ...config import TestConfig


def compile(cfg: "TestConfig") -> None:
    source = find_single_source(cfg)

    # ── native binary ─────────────────────────────────────────
    log(
        f"**[C]** Compiling `{source.name}` → `{cfg.binary}`, compiler_path={cfg.compiler_path}"
    )
    run(
        [
            cfg.compiler_path,
            f"-{cfg.optimization}",
            source,
            "-o",
            cfg.binary,
        ],
        # cwd=cfg.base_dir,
    )

    if cfg.compiler in ("clang", "clang++"):
        # ── LLVM bitcode ──────────────────────────────────────────
        log(f"**[C]** Emitting bitcode → `{cfg.compile_source_bc}`")
        run(
            [
                cfg.compiler_path,
                f"-{cfg.optimization}",
                "-emit-llvm",
                "-c",
                source,
                "-o",
                cfg.compile_source_bc,
            ],
            # cwd=cfg.base_dir,
        )

        # ── LLVM IR (for LLVM-based compilers) ────────────────────
        log(f"**[C]** Disassembling bitcode → `{cfg.compile_source_ir}`")
        run([cfg.llvm_dis, cfg.compile_source_bc, "-o", cfg.compile_source_ir])


def clean(cfg: "TestConfig") -> None:
    remove_if_exists(cfg.binary)
    remove_if_exists(cfg.compile_source_bc)
    remove_if_exists(cfg.compile_source_ir)
