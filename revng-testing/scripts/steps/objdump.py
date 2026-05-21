"""Steps 2 – Generate objdump output from the binary."""

from __future__ import annotations

from ..config import TestConfig
from ..pipeline import Step
from ..utils import log, remove_if_exists, run, run_to_file


class ObjectDumpStep(Step):
    name = "Object dump"

    def run(self, cfg: TestConfig) -> None:
        # Generate objdump output
        log(f"Generating objdump → `{cfg.objdump_disasm}`")
        run_to_file(["objdump", "-M", "intel", "-D", cfg.binary], cfg.objdump_disasm)

    def clean(self, cfg: TestConfig) -> None:
        remove_if_exists(cfg.objdump_disasm)
