"""PrebuiltStep: inject a wllvm-extracted bitcode as the source BC for KleeStep.

Test directory layout expected:
    tests/6_Coreutils/<name>/
        <name>        ← ELF binary (built with wllvm at O0)
        <name>.bc     ← whole-program bitcode (extract-bc output)
"""

from __future__ import annotations

import shutil

from ..config import TestConfig
from ..pipeline import Step
from ..utils import log


class PrebuiltStep(Step):
    name = "Prebuilt BC injection"

    def run(self, cfg: TestConfig) -> None:
        src_bc = cfg.base_dir / f"{cfg.test_name}.bc"
        if not src_bc.exists():
            raise FileNotFoundError(
                f"No prebuilt bitcode found at {src_bc}\n"
                f"Run: extract-bc {cfg.base_dir / cfg.test_name}"
            )
        shutil.copy2(src_bc, cfg.compile_source_bc)
        log(f"Injected prebuilt BC: `{src_bc.name}` → `{cfg.compile_source_bc.name}`")

    def clean(self, cfg: TestConfig) -> None:
        cfg.compile_source_bc.unlink(missing_ok=True)
