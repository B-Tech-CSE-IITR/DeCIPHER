#!/usr/bin/env python3
"""Entry point: ``python run.py [--mode MODE] [--clean] [--test NAME] [--opt LEVEL] [-j N]``."""

from __future__ import annotations

import argparse
import os
import shutil
import sys
import time
from concurrent.futures import ProcessPoolExecutor, as_completed
from datetime import datetime
from pathlib import Path

from scripts.config import (
    DEFAULT_WORKERS,
    MAX_WORKERS,
    OUTPUT_ROOT,
    TESTS_ROOT,
    VERDICT_LATEST_NAME,
    discover_tests,
)
from scripts.results.verdict_tree import (
    Node,
    compute_stats,
    insert_test,
    render_md,
)
from scripts.utils import ensure_dir, log_error


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="testing",
        description="Rev.ng equivalence-checking test pipeline",
    )
    p.add_argument(
        "--mode",
        default="auto",
        choices=["auto", "source", "source-ir-only", "binary", "prebuilt"],
        help="Pipeline mode (default: auto-detect from test directory)",
    )
    p.add_argument("--test", default="./tests", help="Test case name or group folder")
    p.add_argument("--output", "-o", default="./output", help="Output root directory")
    p.add_argument(
        "--lang",
        default="auto",
        help="Source language: c, cpp, go, rust (default: auto-detect from extension)",
    )
    p.add_argument("--compiler", default=None, help="Compiler (default: per language)")
    p.add_argument(
        "--opt", default=None, help="Optimisation level (default: per language)"
    )
    p.add_argument(
        "--setps",
        nargs="+",
        help="Override steps to run (default: per mode, see docs)",
        # --steps "compile;objdump;revng;llvm;klee" --- IGNORE ---
    )
    p.add_argument(
        "--clean", action="store_true", help="Cleans all artefacts, don't run"
    )
    p.add_argument(
        "-j",
        type=int,
        default=DEFAULT_WORKERS,
        metavar="N",
        help="Number of parallel test workers (default: 1)",
    )
    p.add_argument(
        "--verbose",
        "-v",
        action="store_true",
        help="Show full per-step output (default: only final verdict)",
    )
    p.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the steps that would be executed without running them",
    )
    return p


# ── Single-test execution (used by both serial and parallel paths) ────


def run_single_test(
    test_path: str,
    *,
    mode: str,
    language: str,
    compiler: str | None,
    optimization: str | None,
    clean: bool,
    dry_run: bool,
    verbose: bool = False,
    tests_root: Path = TESTS_ROOT,
    output_root: Path = OUTPUT_ROOT,
    progress_queue=None,
) -> tuple[str, bool, str]:
    """Run (or clean) one test case.  Returns (test_label, passed, log_path).

    Designed to be called inside a worker process — all imports are local
    so the module-level log state is per-process.
    """
    from scripts.config import TestConfig
    from scripts.pipeline import Pipeline
    from scripts.steps import MODE_STEPS
    from scripts.utils import open_log, close_log, log, set_quiet

    cfg = TestConfig(
        test_name=test_path,
        mode=mode,
        language=language,
        compiler=compiler,
        optimization=optimization,
        tests_root=tests_root,
        output_root=output_root,
        dry_run=dry_run,
    )

    # Compute label for TUI progress
    _tui_label = (
        Path(test_path).relative_to(tests_root).as_posix()
        if tests_root in Path(test_path).parents
        else Path(test_path).name
    )
    try:
        _tui_rel = str(Path(test_path).relative_to(tests_root))
    except ValueError:
        _tui_rel = Path(test_path).name

    step_classes = MODE_STEPS.get(cfg.mode)
    if step_classes is None:
        if progress_queue is not None:
            progress_queue.put(("init", cfg.test_name, _tui_label, 0))
            progress_queue.put(
                ("finish", cfg.test_name, False, str(cfg.analysis_log), _tui_rel)
            )
        return cfg.test_name, False, str(cfg.analysis_log)

    steps = [cls() for cls in step_classes]
    pipeline = Pipeline(steps)

    # Progress callback for TUI
    def _on_step(event, step_name):
        if progress_queue is not None:
            if event == "start":
                progress_queue.put(("step_start", cfg.test_name, step_name))
            elif event == "done":
                progress_queue.put(("step_done", cfg.test_name))

    if progress_queue is not None:
        progress_queue.put(("init", cfg.test_name, _tui_label, len(steps)))

    pipeline.hard_clean(cfg)
    ensure_dir(cfg.artifact_dir)

    open_log(cfg.analysis_log)
    set_quiet(True if progress_queue is not None else not verbose)
    passed = True
    try:
        if progress_queue is None:
            if clean:
                print(f"Cleaning test: {cfg.artifact_dir.relative_to(OUTPUT_ROOT)}")
            else:
                print(f"Running test: {Path(test_path).relative_to(TESTS_ROOT)}")
        log(
            f"**Mode:** `{cfg.mode}` | **Language:** `{cfg.language}` | "
            f"**Compiler:** `{cfg.compiler}` | **Opt:** `{cfg.optimization}`"
        )
        log(f"**Artifact dir:** `{cfg.artifact_dir}`")

        if clean:
            pipeline.hard_clean(cfg)
        if cfg.dry_run:
            pipeline.dry_run(cfg, on_step=_on_step)
        else:
            # pipeline.clean(cfg)
            passed = pipeline.run(cfg, on_step=_on_step)
    except Exception as exc:
        log_error(str(exc))
        passed = False
    finally:
        close_log()

    if progress_queue is not None:
        progress_queue.put(
            ("finish", cfg.test_name, passed, str(cfg.analysis_log), _tui_rel)
        )
    elif not clean:
        print(
            f"Test {'PASSED' if passed else 'FAILED'}: "
            f"{Path(test_path).relative_to(TESTS_ROOT.parent)}"
            f" (log: {cfg.analysis_log})"
        )
    return cfg.test_name, passed, str(cfg.analysis_log)


# ── Main ──────────────────────────────────────────────────────


def main(argv: list[str] | None = None) -> None:
    args = build_parser().parse_args(argv)

    # Resolve the target path to decide: single test or group?
    # Resolve the raw path (preserving file vs directory distinction)
    _test_p = Path(args.test)
    if _test_p.is_absolute() or args.test.startswith("."):
        resolved_path = _test_p.resolve()
    elif args.test.startswith("tests/"):
        resolved_path = (Path.cwd() / _test_p).resolve()
    else:
        resolved_path = (TESTS_ROOT / _test_p).resolve()
    test_files = discover_tests(resolved_path)

    if not test_files:
        raise SystemExit(f"No test cases found under: {resolved_path}")

    # # ── Single test fast-path (original behaviour, logs to terminal) ──
    # if len(test_files) == 1:
    #     test_label, passed, log_path = run_single_test(
    #         str(test_files[0]),
    #         mode=args.mode,
    #         language=args.lang,
    #         compiler=args.compiler,
    #         optimization=args.opt,
    #         clean=args.clean,
    #         verbose=args.verbose,
    #         tests_root=TESTS_ROOT,
    #         output_root=Path(args.output),
    #         dry_run=args.dry_run,
    #     )
    #     print(f"\nFull log saved to: {log_path}")
    #     sys.exit(0 if passed else 1)

    # ── Multiple tests — run in parallel ──────────────────────────────
    workers = min(len(test_files), min(max(1, args.j), MAX_WORKERS))
    total = len(test_files)
    t0 = time.time()

    # Try TUI progress display (requires ``pip install rich``)
    _use_tui = not args.clean
    try:
        from scripts.tui import run_with_progress, print_summary
    except ImportError:
        _use_tui = False

    if _use_tui:
        print(f"Discovered {total} test(s) under {resolved_path}")
        print(f"Running with -j {workers} parallel workers\n")

        from multiprocessing import Manager

        with Manager() as manager:
            pq = manager.Queue()
            with ProcessPoolExecutor(max_workers=workers) as pool:
                futures = {
                    pool.submit(
                        run_single_test,
                        str(td),
                        mode=args.mode,
                        language=args.lang,
                        compiler=args.compiler,
                        optimization=args.opt,
                        clean=args.clean,
                        verbose=args.verbose,
                        dry_run=args.dry_run,
                        tests_root=TESTS_ROOT,
                        output_root=Path(args.output),
                        progress_queue=pq,
                    ): td
                    for td in test_files
                }
                sorted_results = run_with_progress(pq, total, futures)  # type: ignore
    else:
        results: list[tuple[str, bool, str, Path]] = []
        with ProcessPoolExecutor(max_workers=workers) as pool:
            futures = {
                pool.submit(
                    run_single_test,
                    str(td),
                    mode=args.mode,
                    language=args.lang,
                    compiler=args.compiler,
                    optimization=args.opt,
                    clean=args.clean,
                    verbose=args.verbose,
                    dry_run=args.dry_run,
                    tests_root=TESTS_ROOT,
                    output_root=Path(args.output),
                ): td
                for td in test_files
            }
            for future in as_completed(futures):
                td = futures[future]
                test_label, passed, log_path = future.result()
                try:
                    rel_td = td.relative_to(TESTS_ROOT)
                except ValueError:
                    rel_td = Path(td.name)
                if args.verbose:
                    status = "✓ PASS" if passed else "✗ FAIL"
                    print(f"  [{len(results) + 1}/{total}] {test_label:<40} {status}")
                results.append((test_label, passed, log_path, rel_td))
        sorted_results = sorted(results, key=lambda r: str(r[3]))

    elapsed = time.time() - t0
    n_pass = sum(1 for _, p, _, _ in sorted_results if p)
    n_fail = total - n_pass

    if not args.clean:
        # ── Build verdict text ────────────────────────────────────────────
        border = "=" * 70
        lines: list[str] = []
        lines.append(border)
        lines.append(f" BATCH SUMMARY   ({total} tests, {elapsed:.1f}s, -j {workers})")
        lines.append(border)
        for label, passed, log_path, rel_td in sorted_results:
            status = "PASS" if passed else "FAIL"
            lines.append(f"  {str(rel_td):<45} {status:<6} {log_path}")
        lines.append(border)
        if n_fail == 0:
            lines.append(f" VERDICT: ✓ ALL {total} TESTS PASSED")
        else:
            lines.append(f" VERDICT: ✗ {n_fail}/{total} TESTS FAILED")
            for label, passed, log_path, rel_td in sorted_results:
                if not passed:
                    lines.append(f"    FAIL: {rel_td}  → see {log_path}")
        lines.append(border)

        verdict_text = "\n".join(lines)

        # Build the verdict tree using paths relative to TESTS_ROOT
        root = Node("tests")
        for label, passed, log_path, rel_td in sorted_results:
            try:
                rel_log = str(Path(log_path).relative_to(args.output))
            except ValueError:
                rel_log = log_path
            insert_test(root, rel_td, passed, rel_log)

        compute_stats(root)

        md_lines = [
            "# 🧪 Test Verdict Report",
            "",
            f"> **{total}** tests | "
            f"**{total - n_fail}** passed | "
            f"**{n_fail}** failed | "
            f"**{elapsed:.1f}s** elapsed | "
            f"-j {workers}",
            "",
            "---",
            "",
        ]
        md_lines += render_md(root)
        md_lines.append("")
        md_lines.append("---")
        md_lines.append("")
        if n_fail:
            md_lines.append("## ❌ Failed Tests\n")
            for label, passed, log_path, rel_td in sorted_results:
                if not passed:
                    try:
                        rel_log = str(Path(log_path).relative_to(args.output))
                    except ValueError:
                        rel_log = log_path
                    md_lines.append(f"- **{rel_td}** → [analysis]({rel_log})")
            md_lines.append("")

        verdict_md = "\n".join(md_lines)

        # Print to terminal
        if _use_tui:
            print_summary(total, n_fail, elapsed, sorted_results, Path(args.output))  # type: ignore
        else:
            print(f"\n{verdict_text}")

        # ── Write verdict report to file ────────────────────────
        _save_verdict_report(verdict_md, Path(args.output))

        sys.exit(0 if n_fail == 0 else 1)


def _save_verdict_report(verdict_text: str, output_root: Path) -> None:
    """Store the run report under output/reports/ and refresh report-latest.md."""
    reports_dir = output_root / "reports"
    reports_dir.mkdir(parents=True, exist_ok=True)

    ts = datetime.now().strftime("%Y%m%d-%H%M%S")
    report = reports_dir / f"report-{ts}.md"
    latest = output_root / VERDICT_LATEST_NAME

    stamped_text = verdict_text.replace(
        "# 🧪 Test Verdict Report",
        f"# 🧪 Test Verdict Report\n\n> **Generated:** `{ts}`",
        1,
    )

    report.write_text(stamped_text + "\n")
    shutil.copy2(report, latest)

    print(f"Verdict report saved to: {report}")
    print(f"Latest report saved to: {latest}")


if __name__ == "__main__":
    main()
