#!/usr/bin/env bash
# Populate tests/6_Coreutils/ from wllvm-built coreutils binaries + bitcodes.
# Each utility gets its own subdirectory:
#   tests/6_Coreutils/<name>/
#     <name>      ← ELF binary
#     <name>.bc   ← whole-program bitcode (for KleeStep)
set -euo pipefail

COREUTILS_SRC="/home/decompiler/BTechProject/test-suite/GNU Coreutils/coreutils-8.32"
TESTS_OUT="/home/decompiler/BTechProject/revng-testing/tests/6_Coreutils"

# Curated target list — ordered by expected complexity.
# Tier 1: trivially simple (exit only / no I/O)
# Tier 2: argument-parsing only (return code encodes validity)
# Tier 3: string/numeric processing
TARGETS=(
    # Tier 1 — trivial
    true false sync
    # Tier 2 — arg parsing, return code meaningful
    basename dirname echo logname whoami tty nproc pwd printenv
    # Tier 3 — string / numeric processing
    wc head tail cat tac nl fold
    factor seq base64 base32
    # Extra candidates (may hit complexity limits)
    yes sleep expr
)

mkdir -p "$TESTS_OUT"

OK=0; MISSING=0
for name in "${TARGETS[@]}"; do
    bin="$COREUTILS_SRC/src/$name"
    bc="$COREUTILS_SRC/bc/$name.bc"

    if [ ! -x "$bin" ]; then
        echo "MISSING binary: $name"
        MISSING=$((MISSING+1))
        continue
    fi
    if [ ! -f "$bc" ]; then
        echo "MISSING bitcode: $name  (run build_coreutils.sh first)"
        MISSING=$((MISSING+1))
        continue
    fi

    dest="$TESTS_OUT/$name"
    mkdir -p "$dest"
    cp "$bin" "$dest/$name"
    cp "$bc"  "$dest/$name.bc"
    echo "OK  $name"
    OK=$((OK+1))
done

echo ""
echo "=== $OK tests ready in $TESTS_OUT, $MISSING skipped ==="
