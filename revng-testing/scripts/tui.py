"""Minimal TUI progress display for parallel test runs.

Requires ``pip install rich``.
"""

from __future__ import annotations

import queue as _q
from pathlib import Path

from rich.console import Console
from rich.progress import (
    BarColumn,
    MofNCompleteColumn,
    Progress,
    TaskID,
    TextColumn,
)
import time
from rich.table import Column

console = Console()

# Short labels for step names shown in the progress bar
_SHORT: dict[str, str] = {
    "Compile": "compile",
    "Object dump": "objdump",
    "Rev.ng analysis → IR": "revng",
    "LLVM analysis (verify / instnamer / mem2reg)": "llvm",
    "KLEE equivalence check": "klee",
}


def _short(name: str) -> str:
    return _SHORT.get(name, name.split()[0].lower()[:10])


def run_with_progress(
    progress_queue,
    total_tests: int,
    futures,
) -> list[tuple[str, bool, str, Path]]:
    """Consume *progress_queue* messages and render live progress bars.

    Returns a sorted list of ``(test_label, passed, log_path, rel_td)``.
    """
    progress = Progress(
        TextColumn("{task.fields[label]}", table_column=Column(min_width=35)),
        BarColumn(bar_width=40, complete_style="cyan", finished_style="green"),
        MofNCompleteColumn(),
        TextColumn("{task.fields[info]}"),
        console=console,
        expand=True,
    )

    tasks: dict[str, TaskID] = {}  # test_id → rich task id
    counts: dict[str, int] = {}  # test_id → completed step count
    results: list[tuple[str, bool, str, Path]] = []
    done = 0

    with progress:
        while done < total_tests:
            try:
                msg = progress_queue.get(timeout=0.5)
            except _q.Empty:
                # Safety valve: if every future terminated (crash), stop.
                if all(f.done() for f in futures):
                    break
                continue

            kind = msg[0]

            if kind == "init":
                _, test_id, label, total_steps = msg
                tasks[test_id] = progress.add_task(
                    "",
                    total=total_steps,
                    completed=0,
                    label=label,
                    info="",
                )
                counts[test_id] = 0

            elif kind == "step_start":
                _, test_id, step_name = msg
                tid = tasks.get(test_id)
                if tid is not None:
                    progress.update(tid, info=f"({_short(step_name)})")

            elif kind == "step_done":
                _, test_id = msg
                tid = tasks.get(test_id)
                if tid is not None:
                    counts[test_id] = counts.get(test_id, 0) + 1
                    progress.update(tid, completed=counts[test_id])

            elif kind == "finish":
                _, test_id, passed, log_path, rel_str = msg
                tid = tasks.get(test_id)
                if tid is not None:
                    if passed:
                        # Fill bar to 100 %
                        task_obj = next(
                            (t for t in progress.tasks if t.id == tid), None
                        )
                        if task_obj and task_obj.total is not None:
                            if task_obj.completed < task_obj.total:
                                progress.update(tid, completed=int(task_obj.total))
                        progress.update(tid, info="[bold green]✓ passed")
                    else:
                        progress.update(tid, info="[bold red]✗ failed")

                    # Remove finished task after a short delay to show final status briefly
                    time.sleep(0.5)
                    progress.remove_task(tid)

                results.append((test_id, passed, log_path, Path(rel_str)))
                done += 1

    return sorted(results, key=lambda r: str(r[3]))


def print_summary(
    total: int,
    n_fail: int,
    elapsed: float,
    sorted_results: list[tuple[str, bool, str, Path]],
    output_root: Path,
) -> None:
    """Print a brief one-line summary after the progress bars."""
    console.print()
    if n_fail == 0:
        console.print(f"[bold green]✓ {total}/{total} passed[/] ({elapsed:.1f}s)")
    else:
        console.print(f"[bold red]✗ {n_fail}/{total} failed[/] ({elapsed:.1f}s)")
        for _, passed, log_path, rel_td in sorted_results:
            if not passed:
                try:
                    rel_log = str(Path(log_path))
                except ValueError:
                    rel_log = log_path
                console.print(f"  [red]•[/] {rel_td} → {rel_log}")
