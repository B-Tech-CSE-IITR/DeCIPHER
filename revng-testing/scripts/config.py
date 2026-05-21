"""Configuration and path management for the testing framework."""

from __future__ import annotations
import os
from pathlib import Path

from .utils import ensure_dir

DECIPHER_ROOT = Path(__file__).resolve().parent.parent.parent
PROJECT_ROOT = Path(__file__).resolve().parent.parent

# ── LLVM toolchain ────────────────────────────────────────────
# Allow overriding the LLVM toolchain location via REVNG_LLVM_ROOT env var
LLVM_ROOT = DECIPHER_ROOT / "llvm/llvm16/build/bin"
# LLVM_ROOT = Path("/home/linuxbrew/.linuxbrew/opt/llvm@16/bin")

CLANG = LLVM_ROOT / "clang"
LLVM_LINK = LLVM_ROOT / "llvm-link"
LLVM_DIS = LLVM_ROOT / "llvm-dis"
LLVM_AS = LLVM_ROOT / "llvm-as"
OPT = LLVM_ROOT / "opt"

# Enable or disable the extended LLVM analysis checks (can be overridden via
# environment variable REVNG_RUN_LLVM_ANALYSIS=0). Default ON.
RUN_LLVM_ANALYSIS = os.environ.get("REVNG_RUN_LLVM_ANALYSIS", "1") != "0"

# Default pass pipeline to execute when performing LLVM checks. This is a
# comma-separated string suitable for `opt -passes="..."`. These are kept
# to validation-oriented analysis passes only.
DEFAULT_LLVM_CHECK_PASSES = "verify<domtree>,verify<loops>,verify<scalar-evolution>"

# --- Rev.ng settings ---
REVNG_ROOT = DECIPHER_ROOT / "orchestra/root"
# REVNG_BIN_1 = DECIPHER_ROOT / "orchestra/build/revng/optimized/bin/revng"
REVNG_BIN_1 = DECIPHER_ROOT / "orchestra/root/bin/revng"
REVNG_BIN_2 = "revng"  # fallback to PATH if the above is not found

# --- Klee workspace (for stubs compilation) ---
# KLEE_HEADERS = Path("/home/decompiler/klee-workspace/klee/include")
KLEE_HEADERS = DECIPHER_ROOT / "klee-workspace/klee/include"
KLEE_BIN_1 = DECIPHER_ROOT / "klee-workspace/klee/build/bin/klee"
KLEE_BIN_2 = "klee"  # fallback to PATH if the above is not found

# ── Defaults ──────────────────────────────────────────────────
COMPILER = "clang"
OPTIMIZATION = "O0"

PROJECT_ROOT = Path(__file__).resolve().parent.parent
TESTS_ROOT = PROJECT_ROOT / "tests"
OUTPUT_ROOT = PROJECT_ROOT / "output"

# ── Verdict report paths ──────────────────────────────────────
# VERDICT_REPORTS_DIR = TESTS_ROOT / "reports"
VERDICT_LATEST_NAME = "report-latest.md"

# ── Language defaults ─────────────────────────────────────────
# Extension → (language, default_compiler, default_optimization)
LANGUAGE_DEFAULTS: dict[str, tuple[str, str, str]] = {
    ".c": ("c", "clang", OPTIMIZATION),
    ".cpp": ("cpp", "clang++", OPTIMIZATION),
    ".cc": ("cpp", "clang++", OPTIMIZATION),
    ".go": ("go", "go", "default"),
    ".rs": ("rust", "rustc", "debug"),
}

# --- Parallel execution settings ---
# Number of parallel workers for test execution (set to os.cpu_count() or override with --jobs)
DEFAULT_WORKERS = os.cpu_count() or 10
MAX_WORKERS = 32  # upper limit to prevent excessive parallelism


def detect_language(base_dir: Path) -> str | None:
    """Auto-detect language from source file extensions in the test dir."""
    if not base_dir.is_dir():
        return None
    for child in base_dir.iterdir():
        if child.is_file() and child.suffix in LANGUAGE_DEFAULTS:
            return LANGUAGE_DEFAULTS[child.suffix][0]
    return None


def is_group_dir(directory: Path) -> bool:
    """Return True if *directory* directly contains recognised source files.

    A group directory holds multiple source files, each of which is a
    separate test case.  Binary-only test directories (containing a binary
    whose name matches the directory name) are also treated as group dirs.
    """
    if not directory.is_dir():
        return False
    for child in directory.iterdir():
        if child.is_file() and child.suffix in LANGUAGE_DEFAULTS:
            return True
    # Binary mode: a binary whose name matches the directory
    binary_candidate = directory / directory.name
    if binary_candidate.is_file():
        return True
    return False


# Keep the old name as an alias so any external callers are not broken.
is_test_dir = is_group_dir


def discover_tests(root: Path) -> list[Path]:
    """Return the list of individual test inputs under *root*.

    Two kinds of tests are discovered:
    - **Source tests**: a .c / .cpp / .cc / .go / .rs file is the unit of test.
    - **Prebuilt tests**: a directory that contains both ``<dirname>`` (ELF)
      and ``<dirname>.bc`` (wllvm-extracted bitcode) with no source files.

    Results are sorted for deterministic ordering.
    """
    if root.is_file() and root.suffix in LANGUAGE_DEFAULTS:
        return [root]

    tests: list[Path] = []
    for dirpath, dirnames, filenames in os.walk(root):
        d = Path(dirpath)
        found_source = False
        for fname in filenames:
            f = d / fname
            if f.suffix in LANGUAGE_DEFAULTS:
                tests.append(f)
                found_source = True

        # Prebuilt mode detection: <dirname> binary + <dirname>.bc, no source files
        if not found_source:
            binary_cand = d / d.name
            bc_cand = d / f"{d.name}.bc"
            if binary_cand.is_file() and bc_cand.is_file():
                tests.append(binary_cand)

        dirnames[:] = [dn for dn in dirnames if not dn.startswith(".")]
    return sorted(tests)


def resolve_test_path(test_input: str, tests_root: Path) -> tuple[str, Path]:
    """
    Resolve flexible test path specifications to (test_name, base_dir).

    The **unit of testing is a source file**.  ``test_name`` is the file stem
    and ``base_dir`` is the containing (group) directory.

    Handles:
    - Source file (abs):  '/tests/group/test1.c'  → ('test1',  /tests/group/)
    - Source file (rel):  './tests/group/test1.c' → ('test1',  <resolved>/group/)
    - Source file (name): 'group/test1.c'         → ('test1',  tests_root/group/)
    - Group directory:    './tests/group/'        → ('group',  <resolved>/group/)
    - Simple dir name:    'group'                 → ('group',  tests_root/group/)
    """
    test_path = Path(test_input)

    # Absolute or explicitly relative (starts with . or /) → resolve from cwd
    if test_path.is_absolute() or test_input.startswith("."):
        resolved = test_path.resolve()
    elif test_input.startswith("tests/"):
        resolved = (Path.cwd() / test_path).resolve()
    else:
        # Treat as relative to tests_root
        resolved = (tests_root / test_path).resolve()

    # Source file: use stem as test_name and parent dir as base_dir
    if resolved.is_file():
        if resolved.suffix in LANGUAGE_DEFAULTS:
            return resolved.stem, resolved.parent
        # Unknown file type — fall back to parent directory
        resolved = resolved.parent

    # Directory input: test_name is the directory name
    return resolved.name, resolved


class TestConfig:
    """All derived paths for a single test run.  Plain attributes, no magic.

    Artifact naming convention
    ──────────────────────────
    Every generated file follows the pattern:

        <NN>-<step>.<description>.<ext>

    where:
      NN          – two-digit step order (01-05) for easy sorting
      step        – pipeline step that produces the artifact
                    (compile, objdump, revng, llvm, klee)
      description – what the artifact contains (e.g. source, cleanup-ir,
                    mem2reg, stubs, wrapper, linked)
      ext         – standard file extension (.bc, .ll, .c, .yml, …)

    The binary keeps its original name (the test name) because external
    tools (rev.ng, objdump) expect an undecorated ELF.
    """

    def __init__(
        self,
        test_name: str = "./tests",
        mode: str = "auto",
        language: str = "auto",
        compiler: str | None = None,
        optimization: str | None = None,
        tests_root: Path = TESTS_ROOT,
        output_root: Path = OUTPUT_ROOT,
        dry_run: bool = False,
    ):
        # Top level verdict report (summary of all tests in a group run)
        self.top_level_verdict_report = output_root / VERDICT_LATEST_NAME
        self.dry_run = dry_run

        # ── resolve test path ─────────────────────────────────
        # Supports: 'hello', './tests/hello', './tests/hello/hello.c', etc.
        self.test_name, self.base_dir = resolve_test_path(test_name, tests_root)
        self.output_root = output_root

        # ── resolve source file (if input was a specific file) ──
        _input_p = Path(test_name)
        if not _input_p.is_absolute():
            _input_resolved = (tests_root / test_name).resolve()
        else:
            _input_resolved = _input_p.resolve()
        if _input_resolved.is_file() and _input_resolved.suffix in LANGUAGE_DEFAULTS:
            self.source_file: Path | None = _input_resolved
        else:
            self.source_file = None

        # ── resolve mode ──────────────────────────────────────
        if mode == "auto":
            if self.source_file:
                mode = "source"
            else:
                detected_lang = detect_language(self.base_dir)
                if detected_lang:
                    mode = "source"
                elif (self.base_dir / self.test_name).is_file() and (
                    self.base_dir / f"{self.test_name}.bc"
                ).is_file():
                    mode = "prebuilt"
                else:
                    mode = "binary"
        self.mode = mode

        # ── resolve language ──────────────────────────────────
        if mode in ("binary", "prebuilt"):
            self.language = "unknown"
        elif language != "auto":
            self.language = language
        elif self.source_file and self.source_file.suffix in LANGUAGE_DEFAULTS:
            self.language = LANGUAGE_DEFAULTS[self.source_file.suffix][0]
        else:
            detected = detect_language(self.base_dir)
            self.language = detected if detected else "unknown"

        # ── resolve compiler & optimization ───────────────────
        if mode in ("binary", "prebuilt"):
            self.compiler = "none"
            self.optimization = "none"
        else:
            # look up language defaults, allow CLI overrides
            lang_ext = {v[0]: k for k, v in LANGUAGE_DEFAULTS.items()}
            ext = lang_ext.get(self.language)
            if ext:
                _, default_cc, default_opt = LANGUAGE_DEFAULTS[ext]
            else:
                default_cc, default_opt = COMPILER, OPTIMIZATION
            self.compiler = compiler if compiler is not None else default_cc
            self.optimization = (
                optimization if optimization is not None else default_opt
            )

        # ── artifact_dir ──────────────
        # ── mirror tests/ directory structure into output/ ───────────
        try:
            relative_test_path = self.base_dir.relative_to(tests_root)
        except ValueError:
            # If test is outside tests_root (absolute path case),
            # fall back to just test_name
            relative_test_path = Path(self.test_name)

        if mode == "binary":
            self.artifact_dir = (
                self.output_root / relative_test_path / self.test_name / "analysis"
            )
        else:
            self.artifact_dir = self.output_root / relative_test_path / self.test_name

        ensure_dir(self.artifact_dir)  # make sure it exists for all modes

        # convenience helper
        a = self.artifact_dir

        # tools (re-exported so steps just use cfg.clang, etc.)
        self.clang = CLANG
        self.llvm_link = LLVM_LINK
        self.llvm_dis = LLVM_DIS
        self.llvm_as = LLVM_AS
        self.opt = OPT
        self.klee_headers = KLEE_HEADERS
        self.revng_bin = REVNG_BIN_1 if REVNG_BIN_1.is_file() else REVNG_BIN_2
        # self.revng_bin = REVNG_BIN_2
        self.klee_bin = KLEE_BIN_1 if KLEE_BIN_1.is_file() else KLEE_BIN_2

        # ── resolved compiler path ───────────────────────────
        # For LLVM-based compilers we resolve to the full LLVM_ROOT path;
        # everything else is used as-is (assumed to be on PATH).
        _LLVM_COMPILERS = {"clang", "clang++"}
        if self.compiler in _LLVM_COMPILERS:
            self.compiler_path = LLVM_ROOT / self.compiler
        else:
            self.compiler_path = self.compiler  # bare name, rely on PATH

        # ── binary path ──────────────────────────────────────
        # The binary keeps its plain name (test_name) since external tools
        # (rev.ng, objdump) expect an undecorated ELF binary.
        if mode in ("binary", "prebuilt"):
            self.binary = self.base_dir / self.test_name
        else:
            self.binary = a / self.test_name

        # has_source: whether a ground-truth bitcode exists for KleeStep
        self.has_source = mode in ("source", "prebuilt")

        # detailed Analysis log file
        self.analysis_log = a / "analysis.md"

        # ══════════════════════════════════════════════════════
        #  Artifact paths — naming convention: NN-step.description.ext
        # ══════════════════════════════════════════════════════

        # ── 01  Compile step ──────────────────────────────────
        self.compile_source_bc = a / "01-compile.source.bc"
        self.compile_source_ir = a / "01-compile.source.ll"

        # ── 02  Objdump step ──────────────────────────────────
        self.objdump_disasm = a / "02-objdump.disassembly.txt"

        # ── 03  Rev.ng step ───────────────────────────────────
        self.revng_model = a / "03-revng.model.yml"
        self.revng_resume_dir = a / f"03-revng.{self.test_name}-resume"
        self.revng_lift_zstd = a / "03-revng.lift.bc.zstd"
        self.revng_lift_bc = a / "03-revng.lift.bc"
        self.revng_lift_ll = a / "03-revng.lift.ll"
        self.revng_make_segment_ref_zstd = a / "03-revng.make-segment-ref.bc.zstd"
        self.revng_make_segment_ref_bc = a / "03-revng.make-segment-ref.bc"
        self.revng_make_segment_ref_ll = a / "03-revng.make-segment-ref.ll"
        self.revng_cleanup_ir_zstd = a / "03-revng.cleanup-ir.bc.zstd"
        self.revng_cleanup_ir_bc = a / "03-revng.cleanup-ir.bc"
        self.revng_cleanup_ir_ll = a / "03-revng.cleanup-ir.ll"
        self.revng_recompilable_archive = a / "03-revng.recompilable-archive.tar.gz"
        self.revng_recompilable_archive_dir = a / "03-revng.recompilable-archive"
        self.revng_emit_c_archive = a / "03-revng.emit-c-archive.tar.gz"
        self.revng_emit_c_archive_dir = a / "03-revng.emit-c-archive"
        self.revng_recompiled_isolated_binary = a / "03-revng.recompiled-isolated.bin"

        # ── 04  LLVM analysis step ────────────────────────────
        self.llvm_instnamer_ll = a / "04-llvm.instnamer.ll"
        self.llvm_mem2reg_bc = a / "04-llvm.mem2reg.bc"
        self.llvm_cfg_dir = a / "04-llvm.cfg"
        # Per-test toggle and pass list (can be overridden via env)
        self.run_llvm_analysis = RUN_LLVM_ANALYSIS
        self.llvm_check_passes = os.environ.get(
            "REVNG_LLVM_CHECK_PASSES", DEFAULT_LLVM_CHECK_PASSES
        )

        # ── 05  KLEE equivalence-check step ───────────────────
        # (source-only; only meaningful when has_source is True)
        self.klee_orig_renamed_bc = a / "05-klee.orig-renamed.bc"
        self.klee_orig_renamed_ll = a / "05-klee.orig-renamed.ll"
        self.klee_revng_renamed_bc = a / "05-klee.revng-renamed.bc"
        self.klee_revng_renamed_ll = a / "05-klee.revng-renamed.ll"
        self.klee_stubs_c = a / "05-klee.stubs.c"
        self.klee_stubs_bc = a / "05-klee.stubs.bc"
        self.klee_wrapper_c = a / "05-klee.wrapper.c"
        self.klee_wrapper_bc = a / "05-klee.wrapper.bc"
        self.klee_linked_bc = a / "05-klee.linked.bc"
        self.klee_output_dir = a / "05-klee.output"
