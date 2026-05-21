#!/usr/bin/env bash
# Patch LAVA-M coreutils-8.24-lava-safe directories for:
#   1. Modern glibc compatibility (Ubuntu 22+/24+)
#   2. Build with Clang + emit LLVM IR (.ll) files for DeCHIPHER baseline IR
#
# Usage:
#   ./patch_lava_makefiles.sh [LAVA_M_DIR]
#
# Default LAVA_M_DIR: sibling lava_corpus/LAVA-M relative to this script.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAVA_M_DIR="${1:-${SCRIPT_DIR}/lava_corpus/LAVA-M}"

PROGRAMS=(base64 md5sum uniq who)

# Prefer clang-18 > clang-15 > clang
CLANG="$(command -v clang-18 || command -v clang-15 || command -v clang 2>/dev/null)"
if [[ -z "$CLANG" ]]; then
    echo "ERROR: no clang found in PATH."
    exit 1
fi
echo "Using clang: $CLANG ($(${CLANG} --version | head -1))"

# Local lib dir holding the libacl.so linker symlink (libacl1-dev may be absent)
LOCAL_LIB="${SCRIPT_DIR}/local_lib"
mkdir -p "$LOCAL_LIB"
if [[ ! -L "${LOCAL_LIB}/libacl.so" ]]; then
    LIBACL_SO="$(find /usr/lib /lib -name 'libacl.so*' -not -type d 2>/dev/null | head -1)"
    if [[ -n "$LIBACL_SO" ]]; then
        ln -sf "$LIBACL_SO" "${LOCAL_LIB}/libacl.so"
        echo "Created symlink: ${LOCAL_LIB}/libacl.so -> ${LIBACL_SO}"
    else
        echo "WARNING: libacl not found; builds may fail."
    fi
fi

# ---- Compatibility patches for modern glibc (glibc >= 2.28) ----
patch_glibc_compat() {
    local src_dir="$1"
    echo "  [compat] patching ${src_dir##*/}"

    # Fix IO_ftrylockfile renamed to IO_EOF_SEEN in glibc 2.28
    if grep -rl 'IO_ftrylockfile' "${src_dir}/lib/"*.c 2>/dev/null | grep -q .; then
        sed -i 's/IO_ftrylockfile/IO_EOF_SEEN/g' "${src_dir}"/lib/*.c
        echo "    fixed: IO_ftrylockfile -> IO_EOF_SEEN"
    fi

    # Add missing _IO_IN_BACKUP define
    if [[ -f "${src_dir}/lib/stdio-impl.h" ]] && \
       ! grep -q '_IO_IN_BACKUP' "${src_dir}/lib/stdio-impl.h"; then
        echo "#define _IO_IN_BACKUP 0x100" >> "${src_dir}/lib/stdio-impl.h"
        echo "    fixed: added _IO_IN_BACKUP to stdio-impl.h"
    fi

    # Fix mountlist.c missing sys/sysmacros.h include
    if [[ -f "${src_dir}/lib/mountlist.c" ]] && \
       ! grep -q 'sys/sysmacros.h' "${src_dir}/lib/mountlist.c"; then
        mv "${src_dir}/lib/mountlist.c" "${src_dir}/lib/mountlist.c.bak"
        printf '#include <sys/sysmacros.h>\n' > "${src_dir}/lib/mountlist.c"
        cat "${src_dir}/lib/mountlist.c.bak" >> "${src_dir}/lib/mountlist.c"
        rm "${src_dir}/lib/mountlist.c.bak"
        echo "    fixed: prepended sys/sysmacros.h to mountlist.c"
    fi

    [[ -f "${src_dir}/configure" ]] && chmod +x "${src_dir}/configure"
    [[ -f "${src_dir}/build-aux/git-version-gen" ]] && \
        chmod +x "${src_dir}/build-aux/git-version-gen"
}

# ---- Write per-program LLVM IR build helper ----
#
# Strategy: after configure+make, iterate the .c files that were compiled for
# the target binary and re-compile each with -emit-llvm -S -O0 using the same
# CFLAGS/DEFS/INCLUDES captured from the generated Makefile.
write_build_with_ir() {
    local prog_dir="$1"     # e.g. .../LAVA-M/base64
    local program="$2"      # e.g. base64
    local src_dir="${prog_dir}/coreutils-8.24-lava-safe"

    cat > "${src_dir}/build_with_ir.sh" << BWIR
#!/usr/bin/env bash
# Build the LAVA-M injected ${program} program and emit LLVM IR (.ll) files.
# Run from within: coreutils-8.24-lava-safe/
set -euo pipefail

PROGRAM="${program}"
CLANG="${CLANG}"
LOCAL_LIB="${LOCAL_LIB}"
IR_DIR="llvm_ir"
IR_FLAGS=(-emit-llvm -S -O0 -g -I. -Ilib -I./lib -Isrc -I./src)

echo "[build] Configuring \${PROGRAM} ..."

EXTRA_LIBS="-lacl"

# uniq: disable HAVE_GETC_UNLOCKED so KLEE/AFL can hook libc read functions
if [[ "\$PROGRAM" == "uniq" ]]; then
    find . -type f -name "*.h" -exec sed -i \
        's/#define[[:space:]]*HAVE_GETC_UNLOCKED[[:space:]]*[0-9]/#undef HAVE_GETC_UNLOCKED/g' {} + 2>/dev/null || true
    find . -type f -name "*.h" -exec sed -i \
        's/#define[[:space:]]*HAVE_DECL_GETC_UNLOCKED[[:space:]]*[0-9]/#undef HAVE_GETC_UNLOCKED/g' {} + 2>/dev/null || true
    echo "  [uniq] disabled HAVE_GETC_UNLOCKED"
fi

CC="\$CLANG" CFLAGS="-g -O0" LDFLAGS="-L\${LOCAL_LIB}" \
    ./configure --disable-shared --prefix="\$(pwd)/lava-install" LIBS="\$EXTRA_LIBS" \
    2>&1 | tail -5

echo "[build] Building \${PROGRAM} ..."
make -j"\$(nproc)" 2>&1 | tail -10

echo "[build] Emitting LLVM IR into \${IR_DIR}/ ..."
mkdir -p "\$IR_DIR"

COUNT=0

# 1. Main program source: src/<program>.c  (contains the LAVA bug injections)
MAIN_SRC="src/\${PROGRAM}.c"
if [[ -f "\$MAIN_SRC" ]]; then
    if "\$CLANG" "\${IR_FLAGS[@]}" "\$MAIN_SRC" -o "\${IR_DIR}/\${PROGRAM}.ll" 2>/dev/null; then
        COUNT=\$((COUNT + 1))
        echo "  [IR] \${IR_DIR}/\${PROGRAM}.ll"
    else
        echo "  [WARN] failed to emit IR for \$MAIN_SRC"
    fi
fi

# 2. Library sources: lib/*.c  (support functions linked via libcoreutils.a)
mkdir -p "\${IR_DIR}/lib"
for src in lib/*.c; do
    [[ -f "\$src" ]] || continue
    base="\$(basename "\${src%.c}")"
    if "\$CLANG" "\${IR_FLAGS[@]}" "\$src" -o "\${IR_DIR}/lib/\${base}.ll" 2>/dev/null; then
        COUNT=\$((COUNT + 1))
    fi
done

echo ""
echo "[build] Summary for \${PROGRAM}:"
echo "  Binary:        src/\${PROGRAM}"
echo "  IR (main):     \${IR_DIR}/\${PROGRAM}.ll"
echo "  IR (lib):      \${IR_DIR}/lib/*.ll"
echo "  Total .ll:     \${COUNT}"
ls -lh "\${IR_DIR}/\${PROGRAM}.ll" 2>/dev/null | awk '{print "  main IR size:  " \$5}'
echo ""
echo "  LAVA markers in main IR:"
grep -c 'lava_get\|lava_val' "\${IR_DIR}/\${PROGRAM}.ll" 2>/dev/null | \
    xargs -I{} echo "    {} occurrences"
BWIR
    chmod +x "${src_dir}/build_with_ir.sh"
    echo "  wrote build_with_ir.sh to $(realpath --relative-to="$LAVA_M_DIR" "$src_dir")"
}

# ---- Main ----
echo "=== LAVA-M Makefile Patcher ==="
echo "LAVA_M_DIR : ${LAVA_M_DIR}"
echo "Clang      : ${CLANG}"
echo ""

if [[ ! -d "$LAVA_M_DIR" ]]; then
    echo "ERROR: LAVA_M_DIR not found: ${LAVA_M_DIR}"
    echo "Extract lava_corpus.tar.xz first, then re-run."
    exit 1
fi

for prog in "${PROGRAMS[@]}"; do
    prog_dir="${LAVA_M_DIR}/${prog}"
    src_dir="${prog_dir}/coreutils-8.24-lava-safe"

    if [[ ! -d "$prog_dir" ]]; then
        echo "[${prog}] directory not found — skipping."
        continue
    fi
    if [[ ! -d "$src_dir" ]]; then
        echo "[${prog}] coreutils-8.24-lava-safe not found — skipping."
        continue
    fi

    echo "[${prog}]"
    patch_glibc_compat "$src_dir"
    write_build_with_ir "$prog_dir" "$prog"
    echo ""
done

echo "=== Patching complete. ==="
echo ""
echo "To build base64 with LLVM IR:"
echo "  cd ${LAVA_M_DIR}/base64/coreutils-8.24-lava-safe"
echo "  bash build_with_ir.sh"
