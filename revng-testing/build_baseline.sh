#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
DEFAULT_COREUTILS_SRC=$(realpath "$SCRIPT_DIR/../test-suite/GNU Coreutils/coreutils-8.32")

usage() {
    cat <<'EOF'
Usage: build_baseline.sh <llvm-project/build/bin> [coreutils-src] [build-dir]

Builds GNU Coreutils with WLLVM, then extracts bitcode and native binaries into:
  - baseline_ir/
  - native_bin/

Environment overrides:
  LLVM_COMPILER_PATH  LLVM bin directory (same as the first positional argument)
  COREUTILS_SRC       Coreutils source tree
  COREUTILS_BUILD_DIR Build directory used for the out-of-tree configure/make run
  JOBS                Parallel make jobs (default: nproc)
EOF
}

die() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

on_err() {
    local exit_code=$?
    local line_no=$1
    printf 'Error: failed at line %s\n' "$line_no" >&2
    exit "$exit_code"
}

log() {
    printf '[build_baseline] %s\n' "$*"
}

trap 'on_err $LINENO' ERR

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
    usage
    exit 0
fi

LLVM_BIN_DIR=${1:-${LLVM_COMPILER_PATH:-}}
COREUTILS_SRC=${2:-${COREUTILS_SRC:-$DEFAULT_COREUTILS_SRC}}
COREUTILS_BUILD_DIR=${3:-${COREUTILS_BUILD_DIR:-$COREUTILS_SRC/obj-llvm}}
JOBS=${JOBS:-$(nproc)}

[[ -n "$LLVM_BIN_DIR" ]] || { usage >&2; die "missing LLVM bin directory"; }
[[ -d "$LLVM_BIN_DIR" ]] || die "LLVM bin directory not found: $LLVM_BIN_DIR"
[[ -x "$LLVM_BIN_DIR/clang" ]] || die "clang not found in LLVM bin directory: $LLVM_BIN_DIR/clang"
[[ -d "$COREUTILS_SRC" ]] || die "Coreutils source tree not found: $COREUTILS_SRC"
[[ -x "$COREUTILS_SRC/configure" ]] || die "Coreutils configure script not found: $COREUTILS_SRC/configure"

export LLVM_COMPILER_PATH="$LLVM_BIN_DIR"
export LLVM_COMPILER=clang

command -v wllvm >/dev/null 2>&1 || die "wllvm is not on PATH"
command -v extract-bc >/dev/null 2>&1 || die "extract-bc is not on PATH"
command -v make >/dev/null 2>&1 || die "make is not on PATH"

BASELINE_DIR="$SCRIPT_DIR/baseline_ir"
NATIVE_DIR="$SCRIPT_DIR/native_bin"

rm -rf "$BASELINE_DIR" "$NATIVE_DIR"
mkdir -p "$COREUTILS_BUILD_DIR" "$BASELINE_DIR" "$NATIVE_DIR"

log "Coreutils source : $COREUTILS_SRC"
log "Coreutils build  : $COREUTILS_BUILD_DIR"
log "LLVM bin dir     : $LLVM_BIN_DIR"
log "LLVM compiler    : $LLVM_COMPILER"
log "Jobs             : $JOBS"

pushd "$COREUTILS_BUILD_DIR" >/dev/null

log "Configuring Coreutils with wllvm"
CC=wllvm CFLAGS="-g -O0" "$COREUTILS_SRC/configure" --disable-nls

log "Building Coreutils"
make -j"$JOBS"

SRC_BUILD_DIR="$COREUTILS_BUILD_DIR/src"
[[ -d "$SRC_BUILD_DIR" ]] || die "expected build output directory not found: $SRC_BUILD_DIR"

mapfile -t BINARIES < <(find "$SRC_BUILD_DIR" -maxdepth 1 -type f -perm /111 | sort)
[[ ${#BINARIES[@]} -gt 0 ]] || die "no executable binaries found under $SRC_BUILD_DIR"

log "Extracting bitcode for ${#BINARIES[@]} binaries"
for binary in "${BINARIES[@]}"; do
    name=$(basename "$binary")
    native_dest="$NATIVE_DIR/$name"

    log "  - $name"
    pushd "$BASELINE_DIR" >/dev/null
    extract-bc "$binary"
    popd >/dev/null
    mv -f "$binary" "$native_dest"
done

popd >/dev/null

log "Baseline bitcode written to : $BASELINE_DIR"
log "Native binaries written to  : $NATIVE_DIR"
