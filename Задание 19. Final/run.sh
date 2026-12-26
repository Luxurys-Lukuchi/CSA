#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 4 ]; then
    echo "Usage: $0 N A.bin B.bin C.bin" >&2
    exit 2
fi
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ ! -x "$SCRIPT_DIR/build/sgemm" ]; then
    echo "Error: $SCRIPT_DIR/build/sgemm not found. Run ./build.sh first." >&2
    exit 1
fi
exec "$SCRIPT_DIR/build/sgemm" "$1" "$2" "$3" "$4"