#!/usr/bin/env bash
# compile_cwe78.sh — Compile 5 CWE-78 test cases to ELF + baseline LLVM IR
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TESTCASES_DIR="$SCRIPT_DIR/testcases"
SUPPORT_DIR="$SCRIPT_DIR/testcasesupport"
BUILD_DIR="$SCRIPT_DIR/build"
CLANG="${CLANG:-clang-15}"
LLVM_LINK="${LLVM_LINK:-/usr/bin/llvm-link-15}"

mkdir -p "$BUILD_DIR"

TESTS=(
  "CWE78_OS_Command_Injection__char_file_system_01"
  "CWE78_OS_Command_Injection__char_file_popen_01"
  "CWE78_OS_Command_Injection__char_console_system_01"
  "CWE78_OS_Command_Injection__char_console_popen_01"
  "CWE78_OS_Command_Injection__char_environment_system_01"
)

# compile io.c once
IO_LL="$BUILD_DIR/io.ll"
if [[ ! -f "$IO_LL" ]]; then
  "$CLANG" -emit-llvm -S -O0 -g -I"$SUPPORT_DIR" "$SUPPORT_DIR/io.c" -o "$IO_LL"
fi

for TEST in "${TESTS[@]}"; do
  SRC="$TESTCASES_DIR/${TEST}.c"
  echo "=== $TEST ==="

  # ELF binary
  "$CLANG" -DINCLUDEMAIN -O0 -g -I"$SUPPORT_DIR" \
    "$SRC" "$SUPPORT_DIR/io.c" -o "$BUILD_DIR/$TEST" 2>&1
  chmod +x "$BUILD_DIR/$TEST"

  # Baseline IR + linked BC
  "$CLANG" -DINCLUDEMAIN -emit-llvm -S -O0 -g -I"$SUPPORT_DIR" \
    "$SRC" -o "$BUILD_DIR/${TEST}.ll" 2>&1
  "$LLVM_LINK" "$BUILD_DIR/${TEST}.ll" "$IO_LL" \
    -o "$BUILD_DIR/${TEST}_baseline.bc" 2>&1

  echo "  bin $(ls -lh $BUILD_DIR/$TEST | awk '{print $5}') | ir $(ls -lh $BUILD_DIR/${TEST}.ll | awk '{print $5}')"
done
echo ""
echo "=== Build done ==="
ls -lh "$BUILD_DIR/"
