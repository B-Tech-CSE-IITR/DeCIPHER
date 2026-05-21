#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
REVNG_ROOT="${REVNG_ROOT:-$(realpath "$SCRIPT_DIR/../revng")}"
REVNG_BUILD_DIR="${REVNG_BUILD_DIR:-$REVNG_ROOT/build}"
JOBS="${JOBS:-$(nproc)}"
ORCHESTRA_ROOT="${ORCHESTRA_ROOT:-$(realpath "$SCRIPT_DIR/../orchestra") }"
ORCHESTRA_ROOT="${ORCHESTRA_ROOT% }"
ORCHESTRA_BIN="$ORCHESTRA_ROOT/root/bin"
ORCHESTRA_NODE_CACHE="${ORCHESTRA_NODE_CACHE:-$ORCHESTRA_ROOT/.orchestra/cache/hash-material/nodejs-support:$ORCHESTRA_ROOT/.orchestra/binary-archives/origin/linux-x86-64/nodejs-support:$REVNG_BUILD_DIR/.cache}"
NPM_SHIM_DIR=$(mktemp -d --tmpdir revng-npm-shim.XXXXXXXXXX)

cleanup() {
    rm -rf -- "$NPM_SHIM_DIR"
}
trap cleanup EXIT

if [[ ! -d "$REVNG_ROOT" ]]; then
    echo "Error: revng checkout not found at '$REVNG_ROOT'" >&2
    exit 1
fi

if [[ ! -d "$ORCHESTRA_ROOT" ]]; then
    echo "Error: orchestra checkout not found at '$ORCHESTRA_ROOT'" >&2
    exit 1
fi

cat > "$NPM_SHIM_DIR/npm" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

PORT_FILE=$(mktemp --tmpdir tmp.revng.port-file.XXXXXXXXXX)
CACHE_FOLDER=$(mktemp -d --tmpdir tmp.revng.npm.XXXXXXXXXX)
REPO_PID=0
SCRIPT_FOLDER="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
STATIC_NPM_REGISTRY="/home/decompiler/BTechProject/orchestra/.orchestra/support/nodejs-support/static-npm-registry"

cleanup() {
    trap - SIGINT SIGTERM ERR EXIT
    if [ $REPO_PID -gt 0 ]; then kill $REPO_PID; fi
    rm -rf -- "$PORT_FILE" "$CACHE_FOLDER"
}
trap cleanup SIGINT SIGTERM ERR EXIT

readarray -t CACHES < <(echo "$ORCHESTRA_NODE_CACHE" | tr ':' '\n')
"$STATIC_NPM_REGISTRY" "$PORT_FILE" "${CACHES[@]}" &
REPO_PID=$!

while [ -z "$(cat "$PORT_FILE")" ]; do sleep 0.1s; done
PORT=$(cat "$PORT_FILE")
exec npm.original --registry="http://127.0.0.1:$PORT" --cache="$CACHE_FOLDER" "$@"
EOF
chmod +x "$NPM_SHIM_DIR/npm"

export PATH="$NPM_SHIM_DIR:$ORCHESTRA_BIN:$REVNG_BUILD_DIR/bin:$PATH"
export ORCHESTRA_NODE_CACHE

if [[ ! -x "$REVNG_BUILD_DIR/bin/revng" ]]; then
    echo "Error: expected revng binary at '$REVNG_BUILD_DIR/bin/revng'" >&2
    exit 1
fi

export PYTHONPATH="$SCRIPT_DIR${PYTHONPATH:+:$PYTHONPATH}"
cd "$SCRIPT_DIR"
exec python3 run.py "$@"
