"""Dynamic, language-aware CompileStep.

Dispatches on ``cfg.language`` via a recipe registry.  Each recipe is a
module in this package that exposes a ``compile(cfg)`` function and a
``clean(cfg)`` function.

Adding a new language:
  1. Create ``scripts/steps/compile/<lang>.py`` with ``compile()`` and ``clean()``.
  2. Register it in ``COMPILE_RECIPES`` below.
"""

from __future__ import annotations

from typing import TYPE_CHECKING, Callable, NamedTuple

from ...pipeline import Step
from ...utils import ensure_dir

if TYPE_CHECKING:
    from ...config import TestConfig

# ── recipe type ───────────────────────────────────────────────


class CompileRecipe(NamedTuple):
    """Pair of (compile, clean) callables for a single language."""

    compile: Callable[["TestConfig"], None]
    clean: Callable[["TestConfig"], None]


# ── recipe registry (lazy imports to avoid circular deps) ─────


def _load_recipes() -> dict[str, CompileRecipe]:
    from . import c, cpp, go, rust  # noqa: F811

    return {
        "c": CompileRecipe(compile=c.compile, clean=c.clean),
        "cpp": CompileRecipe(compile=cpp.compile, clean=cpp.clean),
        "go": CompileRecipe(compile=go.compile, clean=go.clean),
        "rust": CompileRecipe(compile=rust.compile, clean=rust.clean),
    }


# Populated on first use.
_RECIPES: dict[str, CompileRecipe] | None = None


def _get_recipes() -> dict[str, CompileRecipe]:
    global _RECIPES
    if _RECIPES is None:
        _RECIPES = _load_recipes()
    return _RECIPES


# ── CompileStep ───────────────────────────────────────────────


class CompileStep(Step):
    """Compile source code to a native binary (and optionally LLVM bitcode).

    Language and compiler are read from ``cfg.language`` and ``cfg.compiler``
    (resolved by ``TestConfig`` from CLI flags / language defaults).
    """

    name = "Compile"

    def run(self, cfg: "TestConfig") -> None:
        ensure_dir(cfg.artifact_dir)

        recipes = _get_recipes()
        recipe = recipes.get(cfg.language)
        if recipe is None:
            supported = ", ".join(sorted(recipes.keys()))
            raise ValueError(
                f"No compile recipe for language '{cfg.language}'. "
                f"Supported: {supported}"
            )

        recipe.compile(cfg)

    def clean(self, cfg: "TestConfig") -> None:
        recipes = _get_recipes()
        recipe = recipes.get(cfg.language)
        if recipe is not None:
            recipe.clean(cfg)
