"""Compile recipe for Go sources."""

from __future__ import annotations

from typing import TYPE_CHECKING

from ...utils import log, remove_if_exists, run
from .helpers import find_single_source

if TYPE_CHECKING:
    from ...config import TestConfig


def compile(cfg: "TestConfig") -> None:
    source = find_single_source(cfg)

    # Go has no meaningful -O flags; cfg.optimization is ignored.
    # Go does not produce LLVM bitcode with the standard toolchain,
    # so we only build the native binary.

    log(f"**[Go]** Building `{source.name}` → `{cfg.binary}`")
    run(
        [
            cfg.compiler,  # typically "go"
            "build",
            "-o",
            str(cfg.binary),
            source.name,
        ],
        cwd=cfg.base_dir,
    )

    # No bitcode emission — compile_source_bc will not exist.
    log("**[Go]** Skipping bitcode emission (not supported by Go toolchain)")


def clean(cfg: "TestConfig") -> None:
    remove_if_exists(cfg.binary)
    # No compile_source_bc to clean for Go.
