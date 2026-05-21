#!/usr/bin/env bash
# Build coreutils-8.32 with wllvm so every utility binary has a companion .bc.
# Run from anywhere; paths are absolute.
set -euo pipefail

COREUTILS_SRC="/home/decompiler/BTechProject/test-suite/GNU Coreutils/coreutils-8.32"
LLVM_BIN="/home/decompiler/klee-workspace/llvm-project-16/build/bin"

echo "=== Step 1: install wllvm ==="
pip install wllvm --break-system-packages --quiet 2>/dev/null || true

echo "=== Step 2: configure coreutils with wllvm ==="
cd "$COREUTILS_SRC"

export LLVM_COMPILER=clang
export LLVM_COMPILER_PATH="$LLVM_BIN"   # use our LLVM-16 clang, not system clang

# Configure only if Makefile is stale / missing
if [ ! -f Makefile ] || [ configure -nt Makefile ]; then
    CC=wllvm \
    CFLAGS="-O0 -g" \
    ./configure \
        --disable-nls \
        --disable-threads \
        2>&1 | tail -5
fi

echo "=== Step 3: build ==="
make -j"$(nproc)" 2>&1 | tail -10

echo "=== Step 4: extract per-binary bitcodes ==="
mkdir -p bc/
BUILT=0; FAILED=0
for bin in src/*; do
    [ -x "$bin" ] && [ -f "$bin" ] || continue
    name="$(basename "$bin")"
    # Skip non-ELF files (scripts, helpers)
    head -c4 "$bin" | grep -qP '^\x7fELF' 2>/dev/null || continue
    if extract-bc "$bin" -o "bc/${name}.bc" 2>/dev/null; then
        BUILT=$((BUILT+1))
        echo "  OK  $name"
    else
        FAILED=$((FAILED+1))
        echo "  --  $name (extract-bc failed)"
    fi
done

echo ""
echo "=== Done: $BUILT bitcodes extracted, $FAILED failed ==="
echo "Bitcodes in: $COREUTILS_SRC/bc/"
