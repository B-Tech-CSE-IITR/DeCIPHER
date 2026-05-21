"""Thin wrappers around subprocess, filesystem operations, and logging.

All output produced by ``log()`` and command-execution helpers is sent to
*both* the terminal (stdout) **and** an ``analysis.txt`` log file inside
the artifact directory.  Call ``open_log`` / ``close_log`` around a
pipeline run to activate file logging.
"""

from __future__ import annotations

import os
import shutil
import subprocess
import sys
import traceback
from io import TextIOWrapper
from pathlib import Path
from typing import Sequence, Union

PathLike = Union[str, Path]

# ── Module-level log file handle ──────────────────────────────
_log_fh: TextIOWrapper | None = None
_quiet: bool = False


def open_log(path: PathLike) -> None:
    """Open (or truncate) the analysis log file."""
    global _log_fh
    _log_fh = open(path, "w")


def close_log() -> None:
    """Flush and close the analysis log file."""
    global _log_fh, _quiet
    if _log_fh is not None:
        _log_fh.close()
        _log_fh = None
    _quiet = False


def set_quiet(quiet: bool = True) -> None:
    """When *quiet*, ``log()`` writes only to the file, not stdout."""
    global _quiet
    _quiet = quiet


def log(msg: str = "", *, end: str = "\n") -> None:
    """Print *msg* to stdout **and** the analysis log file (if open).

    When *quiet* mode is active (see ``set_quiet``), output goes only to
    the log file — nothing is printed to the terminal.
    """
    if not _quiet:
        print(msg, end=end)
    if _log_fh is not None:
        _log_fh.write(msg + end)
        _log_fh.flush()


def log_error(msg: str) -> None:
    """Log an error message (prefixed with ``ERROR:``)."""
    log(f"```bash\nERROR: {msg}\n```")


def log_traceback() -> None:
    """Log the current exception traceback."""
    tb = traceback.format_exc()
    log(f"```bash\n{tb}\n```")
    # log(tb)


# ── Helpers ───────────────────────────────────────────────────


def _str_args(args: Sequence) -> list[str]:
    """Convert all items (including Path objects) to strings."""
    return [str(a) for a in args]


def run(
    args: Sequence, *, cwd: PathLike | None = None, **kwargs
) -> subprocess.CompletedProcess:
    """Run a command, raising on failure.

    stdout and stderr are captured and logged (both terminal + file).
    """
    cmd = _str_args(args)
    log(f"```bash\n $ {' '.join(cmd)}")
    try:
        result = subprocess.run(
            cmd,
            cwd=cwd,
            capture_output=True,
            text=True,
            **kwargs,
        )
    except Exception:
        log("```\n")
        raise
    if result.stdout:
        log(result.stdout.rstrip())
    if result.stderr:
        log(result.stderr.rstrip())
    log("```\n")
    if result.returncode != 0:
        raise subprocess.CalledProcessError(
            result.returncode,
            cmd,
            output=result.stdout,
            stderr=result.stderr,
        )
    return result


def run_to_file(args: Sequence, dest: PathLike, **kwargs) -> None:
    """Run a command and write its stdout to *dest*; log the invocation."""
    cmd = _str_args(args)
    log(f"```bash\n  $ {' '.join(cmd)} > {dest}")
    with open(dest, "w") as fh:
        result = subprocess.run(
            cmd, stdout=fh, stderr=subprocess.PIPE, text=True, **kwargs
        )
    if result.stderr:
        log(result.stderr.rstrip())
    log("```\n")
    if result.returncode != 0:
        raise subprocess.CalledProcessError(
            result.returncode,
            cmd,
            stderr=result.stderr,
        )


def ensure_dir(path: PathLike) -> None:
    os.makedirs(path, exist_ok=True)


def remove_if_exists(path: PathLike) -> None:
    """Silently remove a file or directory tree if it exists."""
    if not os.path.exists(path):
        return
    if os.path.isdir(path):
        shutil.rmtree(path)
    else:
        os.remove(path)


def write_text(path: PathLike, content: str) -> None:
    with open(path, "w") as fh:
        fh.write(content)


def read_text(path: PathLike) -> str:
    with open(path, "r") as fh:
        return fh.read()
