#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
KLEE_RUNNER="$SCRIPT_DIR/run_klee_target.sh"

usage() {
    cat <<'EOF'
Usage: verify_equivalence.sh <program-name>

Scaffold for the Coreutils equivalence loop:
  1. Use baseline_ir/<program>.bc
  2. Lift native_bin/<program> to lifted_ir/<program>.bc
  3. Run KLEE on both bitcode files
  4. Diff the extracted KLEE summaries

Environment overrides:
  LIFTER_CMD   Placeholder decompiler command (default: ./my_decompiler)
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
    printf '[verify_equivalence] %s\n' "$*"
}

extract_summary() {
    local run_dir=$1
    local summary_file=$2

    {
        printf '== %s ==\n' "$run_dir"
        if [[ -f "$run_dir/messages.txt" ]]; then
            grep -E 'completed paths|completed states|generated paths|KLEE: done|KLEE: WARNING|KLEE: ERROR' "$run_dir/messages.txt" || true
        fi
        if [[ -f "$run_dir/run.stats" ]]; then
            printf '\n[run.stats tail]\n'
            tail -n 20 "$run_dir/run.stats" || true
        fi
    } > "$summary_file"
}

cleanup() {
    rm -f -- "${BASELINE_SUMMARY:-}" "${LIFTED_SUMMARY:-}"
}

trap 'on_err $LINENO' ERR

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
    usage
    exit 0
fi

PROGRAM=${1:-}
LIFTER_CMD=${LIFTER_CMD:-./my_decompiler}

[[ -n "$PROGRAM" ]] || { usage >&2; die "missing program name"; }

BASELINE_BC="$SCRIPT_DIR/baseline_ir/$PROGRAM.bc"
NATIVE_BIN="$SCRIPT_DIR/native_bin/$PROGRAM"
LIFTED_DIR="$SCRIPT_DIR/lifted_ir"
LIFTED_BC="$LIFTED_DIR/$PROGRAM.bc"
RUN_ROOT="$SCRIPT_DIR/klee-runs"
BASELINE_RUN="$RUN_ROOT/${PROGRAM}-baseline"
LIFTED_RUN="$RUN_ROOT/${PROGRAM}-lifted"

[[ -f "$BASELINE_BC" ]] || die "baseline bitcode not found: $BASELINE_BC"
[[ -x "$NATIVE_BIN" || -f "$NATIVE_BIN" ]] || die "native binary not found: $NATIVE_BIN"

mkdir -p "$LIFTED_DIR" "$RUN_ROOT"

log "Baseline bitcode : $BASELINE_BC"
log "Native binary    : $NATIVE_BIN"
log "Lifted bitcode   : $LIFTED_BC"
log "Lifter command   : $LIFTER_CMD"

if [[ ! -f "$LIFTED_BC" ]]; then
    log "Lifting native binary with the placeholder decompiler command"
    log "  $LIFTER_CMD $NATIVE_BIN -o $LIFTED_BC"
    if [[ ! -x "$LIFTER_CMD" ]]; then
        die "placeholder lifter not found at '$LIFTER_CMD'; set LIFTER_CMD or create the decompiler binary"
    fi
    "$LIFTER_CMD" "$NATIVE_BIN" -o "$LIFTED_BC"
fi

log "Running KLEE on baseline bitcode"
"$KLEE_RUNNER" "$BASELINE_BC" "${PROGRAM}-baseline"

log "Running KLEE on lifted bitcode"
"$KLEE_RUNNER" "$LIFTED_BC" "${PROGRAM}-lifted"

BASELINE_SUMMARY=$(mktemp --tmpdir "${PROGRAM}.baseline.XXXXXX")
LIFTED_SUMMARY=$(mktemp --tmpdir "${PROGRAM}.lifted.XXXXXX")
trap cleanup EXIT
trap 'cleanup; on_err $LINENO' ERR

extract_summary "$BASELINE_RUN/klee-out-0" "$BASELINE_SUMMARY"
extract_summary "$LIFTED_RUN/klee-out-0" "$LIFTED_SUMMARY"

cat <<EOF
Compare the KLEE summaries with:

diff -u "$BASELINE_SUMMARY" "$LIFTED_SUMMARY"

For the full outputs, inspect:
  $BASELINE_RUN/klee-out-0
  $LIFTED_RUN/klee-out-0

If you want a quick check of the KLEE result directories themselves:
diff -ru "$BASELINE_RUN/klee-out-0" "$LIFTED_RUN/klee-out-0"
EOF
