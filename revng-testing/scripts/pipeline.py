"""Base class and runner for pipeline steps."""

from __future__ import annotations

import subprocess
import time
import shutil
from abc import ABC, abstractmethod
from typing import TYPE_CHECKING

from .utils import ensure_dir, log, log_error, log_traceback

if TYPE_CHECKING:
    from .config import TestConfig


class Step(ABC):
    """A single stage in the testing pipeline."""

    name: str = ""  # human-readable label, set by subclasses

    @abstractmethod
    def run(self, cfg: TestConfig) -> None:
        """Execute the step."""

    def clean(self, cfg: TestConfig) -> None:
        """Remove artefacts produced by this step (optional override)."""


class StepResult:
    """Outcome of a single step execution."""

    def __init__(self, name: str, index: int, total: int):
        self.name = name
        self.index = index
        self.total = total
        self.success = True
        self.elapsed: float = 0.0
        self.error_message: str = ""
        self.error_detail: str = ""

    @property
    def tag(self) -> str:
        return f"[{self.index}/{self.total}]"


class Pipeline:
    """Executes an ordered list of Steps."""

    def __init__(self, steps: list[Step]) -> None:
        self.steps = steps

    def run(self, cfg: TestConfig, on_step=None) -> bool:
        """Execute all steps. Returns True if all steps passed."""
        total = len(self.steps)
        results: list[StepResult] = []
        failed = False
        ensure_dir(cfg.artifact_dir)

        for idx, step in enumerate(self.steps, 1):
            result = StepResult(step.name, idx, total)
            header = f"{result.tag} {step.name}"
            log(f"\n---")
            log(f"## {header}")

            if failed:
                result.success = False
                result.error_message = "Skipped (earlier step failed)"
                log(f"\n> ⏭️ **SKIPPED** (earlier step failed)")
                results.append(result)
                continue

            if on_step:
                on_step("start", step.name)

            t0 = time.time()
            try:
                step.run(cfg)
                result.elapsed = time.time() - t0
                log(f"\n> ✅ **Done** ({result.elapsed:.1f}s)")
                if on_step:
                    on_step("done", step.name)
            except subprocess.CalledProcessError as exc:
                result.elapsed = time.time() - t0
                result.success = False
                cmd_str = " ".join(str(a) for a in (exc.cmd or []))
                result.error_message = (
                    f"Command exited with code {exc.returncode}: {cmd_str}"
                )
                stderr_snippet = (exc.stderr or "").strip()
                if stderr_snippet:
                    result.error_detail = stderr_snippet
                log_error(result.error_message)
                if result.error_detail:
                    log(f"\n```bash\n{result.error_detail}\n```")
                failed = True
            except Exception as exc:
                result.elapsed = time.time() - t0
                result.success = False
                result.error_message = f"{type(exc).__name__}: {exc}"
                log_error(result.error_message)
                log_traceback()
                failed = True

            results.append(result)

        # ── Final verdict ─────────────────────────────────────
        return self._write_verdict(results)

    def dry_run(self, cfg: TestConfig, on_step=None) -> None:
        """Print the steps that would be executed without running them."""
        log(f"\n---")
        log(f"## 🚧 Dry Run: Pipeline Steps")
        log("")
        for idx, step in enumerate(self.steps, 1):
            log(f"{idx}. {step.name}")
            if on_step:
                on_step("start", step.name)
                on_step("done", step.name)
        log("\n---")

    # ------------------------------------------------------------------
    @staticmethod
    def _write_verdict(results: list[StepResult]) -> bool:
        """Write a structured summary table + final PASS/FAIL verdict.

        Returns True when every step passed.
        """

        log(f"\n---")
        log(f"## 📋 Pipeline Summary")
        log("")
        log("| # | Step | Status | Time |")
        log("|---|------|--------|------|")

        all_ok = True
        for r in results:
            if r.success:
                status = "✅ PASS"
            elif r.error_message.startswith("Skipped"):
                status = "⏭️ SKIP"
            else:
                status = "❌ FAIL"
                all_ok = False

            time_str = f"{r.elapsed:.1f}s" if r.elapsed else "-"
            log(f"| {r.tag} | {r.name} | {status} | {time_str} |")

        log("")
        if not all_ok:
            log("### Failure Details\n")
            for r in results:
                if (
                    not r.success
                    and r.error_message
                    and not r.error_message.startswith("Skipped")
                ):
                    log(f"- **{r.tag} {r.name}**:")
                    log(f"```bash\n{r.error_message}\n```")
                    if r.error_detail:
                        log(f"```bash\n{r.error_detail}\n  ```")
            log("")

        log("---")
        if all_ok:
            log("### ✅ VERDICT: ALL STEPS PASSED")
        else:
            first_fail = next(
                r
                for r in results
                if not r.success and not r.error_message.startswith("Skipped")
            )
            log(f"### ❌ VERDICT: FAILED at step {first_fail.tag} {first_fail.name}")
        log("---")
        return all_ok

    def clean(self, cfg: TestConfig) -> None:
        for step in self.steps:
            step.clean(cfg)
        log("> 🧹 Cleaned up all generated artefacts.")

    def hard_clean(self, cfg: TestConfig) -> None:
        """Remove the entire output directory and all generated artefacts."""
        # force delete the entire artifact directory along with its contents
        shutil.rmtree(cfg.artifact_dir, ignore_errors=True)
        # log("> 🧹 Performed hard clean of all generated artefacts.")
