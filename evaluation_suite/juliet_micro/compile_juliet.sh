#!/usr/bin/env bash
# compile_juliet.sh — Compile 5 CWE401 Juliet test cases into
#   1) a standalone ELF binary (for revng lifting)
#   2) baseline linked LLVM bitcode (for SVF baseline analysis)
#
# Both builds use -O0 -g so SVF sees explicit source-to-sink flows.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TESTCASES_DIR="$SCRIPT_DIR/testcases"
SUPPORT_DIR="$SCRIPT_DIR/testcasesupport"
BUILD_DIR="$SCRIPT_DIR/build"
CLANG="${CLANG:-clang-15}"
LLVM_LINK="${LLVM_LINK:-/usr/bin/llvm-link-15}"

mkdir -p "$BUILD_DIR"

TESTS=(
  "CWE401_Memory_Leak__int_malloc_01"
  "CWE401_Memory_Leak__int64_t_malloc_01"
  "CWE401_Memory_Leak__char_malloc_01"
  "CWE401_Memory_Leak__malloc_realloc_int_01"
  "CWE401_Memory_Leak__malloc_realloc_char_01"
)

# Compile testcasesupport/io.c to IR once (shared by all tests)
IO_LL="$BUILD_DIR/io.ll"
if [[ ! -f "$IO_LL" ]]; then
  echo "[support] compiling io.c → ir"
  "$CLANG" -emit-llvm -S -O0 -g \
    -I"$SUPPORT_DIR" \
    "$SUPPORT_DIR/io.c" -o "$IO_LL" 2>&1
fi

for TEST in "${TESTS[@]}"; do
  SRC="$TESTCASES_DIR/${TEST}.c"
  if [[ ! -f "$SRC" ]]; then
    echo "[SKIP] $TEST — source not found"
    continue
  fi
  echo ""
  echo "=== $TEST ==="

  # ── 1. ELF binary (for revng lifting) ────────────────────────────────────
  BINARY="$BUILD_DIR/$TEST"
  echo "  [bin] $TEST"
  "$CLANG" -DINCLUDEMAIN -O0 -g \
    -I"$SUPPORT_DIR" \
    "$SRC" "$SUPPORT_DIR/io.c" \
    -o "$BINARY" 2>&1
  chmod +x "$BINARY"

  # ── 2. Baseline LLVM IR for the test source ───────────────────────────────
  TEST_LL="$BUILD_DIR/${TEST}.ll"
  echo "  [ir]  ${TEST}.ll"
  "$CLANG" -DINCLUDEMAIN -emit-llvm -S -O0 -g \
    -I"$SUPPORT_DIR" \
    "$SRC" -o "$TEST_LL" 2>&1

  # ── 3. Linked baseline bitcode (test + io) ────────────────────────────────
  LINKED_BC="$BUILD_DIR/${TEST}_baseline.bc"
  echo "  [link] ${TEST}_baseline.bc"
  "$LLVM_LINK" "$TEST_LL" "$IO_LL" -o "$LINKED_BC" 2>&1

  echo "  binary:  $(ls -lh $BINARY | awk '{print $5}')"
  echo "  ir:      $(ls -lh $TEST_LL | awk '{print $5}')"
  echo "  linked:  $(ls -lh $LINKED_BC | awk '{print $5}')"
done

echo ""
echo "=== Build complete. Artifacts in $BUILD_DIR ==="
ls -lh "$BUILD_DIR/"
