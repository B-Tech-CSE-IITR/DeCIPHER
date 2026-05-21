from .compile import CompileStep
from .objdump import ObjectDumpStep
from .revng import RevngStep
from .llvm import LlvmAnalysisStep
from .klee import KleeStep
from .prebuilt import PrebuiltStep

# ── Mode → step mapping ──────────────────────────────────────
MODE_STEPS: dict[str, list[type]] = {
    "source": [
        CompileStep,
        ObjectDumpStep,
        RevngStep,
        LlvmAnalysisStep,
        KleeStep,
    ],
    "source-ir-only": [
        CompileStep,
        RevngStep,
        LlvmAnalysisStep,
    ],
    "binary": [
        ObjectDumpStep,
        RevngStep,
        LlvmAnalysisStep,
    ],
    # prebuilt: binary + companion .bc already exist (e.g. wllvm-built coreutils)
    "prebuilt": [
        PrebuiltStep,    # copies <name>.bc → 01-compile.source.bc
        ObjectDumpStep,
        RevngStep,
        LlvmAnalysisStep,
        KleeStep,
    ],
}
