#!/usr/bin/env python3
import os
import sys
import subprocess
import argparse
from pathlib import Path

# ==========================================
# 1. Dynamic Path Resolution
# ==========================================
# Resolves paths relative to this script (BTechProject/revng-testing/scripts/csmith.py)
SCRIPT_DIR = Path(__file__).resolve().parent
REVNG_TESTING_DIR = SCRIPT_DIR.parent
BTECH_PROJECT_DIR = REVNG_TESTING_DIR.parent

ORCHESTRA_BIN = BTECH_PROJECT_DIR / "orchestra" / "root" / "bin"

# Target output directory based on your tree
OUTPUT_ROOT = REVNG_TESTING_DIR / "tests" / "5_CSmith_TestCases"

# CSmith paths based on previous context
CSMITH_ROOT = BTECH_PROJECT_DIR / "test-case-gen" / "csmith"
CSMITH_BIN = BTECH_PROJECT_DIR / "test-case-gen" / "local_install" / "bin" / "csmith"
if not CSMITH_BIN.exists():
    CSMITH_BIN = CSMITH_ROOT / "build" / "src" / "csmith"
CSMITH_INCLUDE = BTECH_PROJECT_DIR / "test-case-gen" / "local_install" / "include"
if not CSMITH_INCLUDE.exists():
    CSMITH_INCLUDE = CSMITH_ROOT / "runtime"
CLANG_BIN = ORCHESTRA_BIN / "clang"
CLANGXX_BIN = ORCHESTRA_BIN / "clang++"

# ==========================================
# 2. CSmith Feature Categories & Flags
# ==========================================
CATEGORY_FLAGS = {
    "01_Pure_Control_Flow": [
        "--no-pointers", "--no-arrays", "--no-structs", "--no-unions", 
        "--no-math64", "--no-bitfields", "--jumps", "--max-funcs", "5", "--max-block-depth", "8"
    ],
    "02_Arithmetic_And_Bitwise": [
        "--no-pointers", "--no-arrays", "--no-structs", "--no-unions", 
        "--math64", "--bitfields", "--max-funcs", "3"
    ],
    "03_Pointers_And_Arrays": [
        "--pointers", "--max-pointer-depth", "4", "--arrays", "--max-array-dim", "4", 
        "--no-structs", "--no-unions", "--max-funcs", "3"
    ],
    "04_Structs_And_Unions": [
        "--no-pointers", "--no-arrays", "--structs", "--unions", 
        "--max-struct-fields", "12", "--packed-struct"
    ],
    "05_Interprocedural_ABI": [
        "--max-funcs", "25", "--structs", "--unions"
    ],
    "06_Exhaustive_Chaos": [] # Empty list runs default (everything enabled)
}

def check_dependencies():
    """Ensure CSmith is built and headers exist before starting."""
    if not CSMITH_BIN.exists():
        print(f"❌ Error: CSmith binary not found at {CSMITH_BIN}")
        print("Did you compile it in the test-case-gen/csmith/build directory?")
        sys.exit(1)
    if not CSMITH_INCLUDE.exists():
        print(f"❌ Error: CSmith runtime headers not found at {CSMITH_INCLUDE}")
        sys.exit(1)
    if not CLANG_BIN.exists():
        print(f"❌ Error: clang not found at {CLANG_BIN}")
        sys.exit(1)
    if not CLANGXX_BIN.exists():
        print(f"❌ Error: clang++ not found at {CLANGXX_BIN}")
        sys.exit(1)

def generate_tests(num_tests):
    print("==========================================================")
    print("Starting Exhaustive CSmith Test Generation (Python Pipeline)")
    print(f"Generating {num_tests} tests per category...")
    print(f"Output Directory: {OUTPUT_ROOT}")
    print("==========================================================")

    # Ensure root output directory exists
    OUTPUT_ROOT.mkdir(parents=True, exist_ok=True)

    for category, flags in CATEGORY_FLAGS.items():
        category_dir = OUTPUT_ROOT / category
        category_dir.mkdir(exist_ok=True)
        print(f"-> Populating {category}...")

        for i in range(1, num_tests + 1):
            idx_str = f"{i:03d}" # Zero-pad index (e.g., 001)
            test_base = category_dir / f"test_{idx_str}"
            
            c_file = test_base.with_suffix('.c')
            truth_ll = category_dir / f"test_{idx_str}_truth.ll"
            target_bin = category_dir / f"test_{idx_str}_target.bin"

            # 1. Run CSmith to generate .c file
            csmith_cmd = [str(CSMITH_BIN)] + flags
            with open(c_file, 'w') as out_f:
                subprocess.run(csmith_cmd, stdout=out_f, check=True)

            # 2. Compile Ground Truth LLVM IR (-O0 to preserve logic)
            clang_truth_cmd = [
                str(CLANG_BIN), f"-I{CSMITH_INCLUDE}", "-O0", "-S", "-emit-llvm",
                str(c_file), "-o", str(truth_ll)
            ]
            subprocess.run(clang_truth_cmd, check=True, capture_output=True)

            # 3. Compile Target Binary (-O2 for realistic lifter input)
            clang_target_cmd = [
                str(CLANG_BIN), f"-I{CSMITH_INCLUDE}", "-O2",
                str(c_file), "-o", str(target_bin)
            ]
            subprocess.run(clang_target_cmd, check=True, capture_output=True)

    total_generated = len(CATEGORY_FLAGS) * num_tests
    print("==========================================================")
    print("✅ Test suite generation complete!")
    print(f"Generated {total_generated} total test configurations.")
    print("==========================================================")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Generate CSmith test suite for decompiler testing.")
    parser.add_argument("num_tests", type=int, nargs='?', default=5, 
                        help="Number of tests to generate per category (default: 5)")
    args = parser.parse_args()

    check_dependencies()
    generate_tests(args.num_tests)