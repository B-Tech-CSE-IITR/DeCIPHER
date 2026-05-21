"""Compile helpers shared across language recipes."""

from __future__ import annotations

from pathlib import Path
from typing import TYPE_CHECKING

from ...config import LANGUAGE_DEFAULTS

if TYPE_CHECKING:
    from ...config import TestConfig


# Extension → language  (reverse lookup from LANGUAGE_DEFAULTS)
_LANG_EXTENSIONS: dict[str, list[str]] = {}
for _ext, (_lang, _, _) in LANGUAGE_DEFAULTS.items():
    _LANG_EXTENSIONS.setdefault(_lang, []).append(_ext)


def find_source_files(cfg: "TestConfig") -> list[Path]:
    """Return all source files in ``cfg.base_dir`` that match ``cfg.language``."""
    extensions = _LANG_EXTENSIONS.get(cfg.language, [])
    if not extensions:
        return []
    return sorted(
        p for p in cfg.base_dir.iterdir() if p.is_file() and p.suffix in extensions
    )


def find_single_source(cfg: "TestConfig") -> Path:
    """Return the source file for this test.

    If ``cfg.source_file`` is set (i.e. the test was specified as a
    concrete file path), return it directly.  Otherwise fall back to
    searching the base directory:
      1. File whose stem matches ``cfg.test_name``
      2. Otherwise the first file alphabetically
    """
    # Fast path: the exact source file is already known.
    if getattr(cfg, "source_file", None) is not None and cfg.source_file.is_file():
        return cfg.source_file

    sources = find_source_files(cfg)
    if not sources:
        raise FileNotFoundError(
            f"No {cfg.language} source files found in {cfg.base_dir}"
        )
    if len(sources) == 1:
        return sources[0]
    # Multiple files – prefer stem == test_name, else first alphabetically
    for s in sources:
        if s.stem == cfg.test_name:
            return s
    return sources[0]
