#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)

usage() {
    cat <<'EOF'
Usage: run_klee_target.sh <target.bc> <output-name>

Runs KLEE over a single bitcode file with Coreutils-oriented flags.
Results are written under:
  ./klee-runs/<output-name>/klee-out-0/

Environment overrides:
  KLEE_BIN      Path to the KLEE binary (default: command -v klee)
  KLEE_RUN_ROOT Base directory for KLEE run folders (default: ./klee-runs)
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
    printf '[run_klee_target] %s\n' "$*"
}

trap 'on_err $LINENO' ERR

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
    usage
    exit 0
fi

TARGET_BC=${1:-}
OUTPUT_NAME=${2:-}
KLEE_BIN=${KLEE_BIN:-$(command -v klee 2>/dev/null || true)}
KLEE_RUN_ROOT=${KLEE_RUN_ROOT:-$SCRIPT_DIR/klee-runs}

[[ -n "$TARGET_BC" ]] || { usage >&2; die "missing target bitcode path"; }
[[ -n "$OUTPUT_NAME" ]] || { usage >&2; die "missing output directory name"; }
[[ -n "$KLEE_BIN" ]] || die "klee is not on PATH; set KLEE_BIN explicitly"

TARGET_BC=$(realpath "$TARGET_BC")
[[ -f "$TARGET_BC" ]] || die "bitcode file not found: $TARGET_BC"

RUN_DIR="$KLEE_RUN_ROOT/$OUTPUT_NAME"
rm -rf "$RUN_DIR"
mkdir -p "$RUN_DIR"

log "Target bitcode : $TARGET_BC"
log "Run directory   : $RUN_DIR"
log "KLEE binary     : $KLEE_BIN"

pushd "$RUN_DIR" >/dev/null

"$KLEE_BIN" \
    --simplify-sym-indices \
    --write-cvcs \
    --write-cov \
    --output-module \
    --max-memory=1000 \
    --disable-inlining \
    --optimize \
    --use-forked-solver \
    --use-cex-cache \
    --libc=uclibc \
    --posix-runtime \
    --external-calls=all \
    "$TARGET_BC" \
    --sym-args 0 1 10 \
    --sym-args 0 2 2 \
    --sym-files 1 8 \
    --sym-stdin 8 \
    --sym-stdout

popd >/dev/null

log "KLEE completed; output directory is $RUN_DIR/klee-out-0"
