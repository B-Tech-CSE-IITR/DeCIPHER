#!/usr/bin/env bash

set -euo pipefail

usage() {
    echo "Usage: $0 [-r] <directory>"
    exit 1
}

RECURSIVE=0

while getopts ":r" opt; do
    case "$opt" in
        r) RECURSIVE=1 ;;
        *) usage ;;
    esac
done

shift $((OPTIND - 1))

DIR="${1:-}"

[ -z "$DIR" ] && usage
[ ! -d "$DIR" ] && { echo "Error: '$DIR' is not a directory"; exit 1; }

process_file() {
    local zst="$1"
    local bc="${zst%.zst}"
    local ll="${bc%.bc}.ll"

    echo "Decompressing: $zst"
    zstd -d -f "$zst" -o "$bc"

    if [[ "$bc" == *.bc ]]; then
        echo "Disassembling: $bc → $ll"
        llvm-dis "$bc" -o "$ll"
    else
        echo "Skipping llvm-dis (not a .bc file): $bc"
    fi
}

export -f process_file

if [ "$RECURSIVE" -eq 1 ]; then
    find "$DIR" -type f -name "*.zst" -print0 |
    while IFS= read -r -d '' file; do
        process_file "$file"
    done
else
    shopt -s nullglob
    for file in "$DIR"/*.zst; do
        process_file "$file"
    done
fi