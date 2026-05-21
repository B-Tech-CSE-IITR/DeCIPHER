"""Compile recipe for Rust sources."""

from __future__ import annotations

from typing import TYPE_CHECKING

from ...utils import log, remove_if_exists, run
from .helpers import find_single_source

if TYPE_CHECKING:
    from ...config import TestConfig


# Map cfg.optimization values to rustc flags.
_RUST_OPT_FLAGS: dict[str, list[str]] = {
    "debug": [],  # default (no optimisation)
    "release": ["-C", "opt-level=3"],
    "0": ["-C", "opt-level=0"],
    "1": ["-C", "opt-level=1"],
    "2": ["-C", "opt-level=2"],
    "3": ["-C", "opt-level=3"],
}


def _opt_flags(cfg: "TestConfig") -> list[str]:
    """Translate ``cfg.optimization`` into rustc CLI flags."""
    return _RUST_OPT_FLAGS.get(cfg.optimization, [])


def compile(cfg: "TestConfig") -> None:
    source = find_single_source(cfg)
    opt = _opt_flags(cfg)

    # ── native binary ─────────────────────────────────────────
    log(f"**[Rust]** Compiling `{source.name}` → `{cfg.binary}`")
    run(
        [
            cfg.compiler,  # typically "rustc"
            "--edition",
            "2021",
            *opt,
            str(source),
            "-o",
            str(cfg.binary),
        ],
        cwd=cfg.base_dir,
    )

    # ── LLVM bitcode ──────────────────────────────────────────
    log(f"**[Rust]** Emitting bitcode → `{cfg.compile_source_bc}`")
    run(
        [
            cfg.compiler,
            "--edition",
            "2021",
            *opt,
            "--emit=llvm-bc",
            str(source),
            "-o",
            str(cfg.compile_source_bc),
        ],
        cwd=cfg.base_dir,
    )

    log(f"**[Rust]** Emitting LLVM IR → `{cfg.compile_source_ir}`")
    run(
        [
            cfg.compiler,
            "--edition",
            "2021",
            *opt,
            "--emit=llvm-ir",
            str(source),
            "-o",
            str(cfg.compile_source_ir),
        ],
        cwd=cfg.base_dir,
    )


def clean(cfg: "TestConfig") -> None:
    remove_if_exists(cfg.binary)
    remove_if_exists(cfg.compile_source_bc)
    remove_if_exists(cfg.compile_source_ir)
