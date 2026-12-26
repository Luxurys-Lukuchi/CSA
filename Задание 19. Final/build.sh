#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$SCRIPT_DIR/build"
IMPL="${1:-src/v6_omp_private_packA.c}"
gcc -O3 -march=native -mavx2 -mfma -fopenmp -std=c17 -Wall -Wextra -Wpedantic \
    "$SCRIPT_DIR/src/main.c" "$SCRIPT_DIR/$IMPL" -o "$SCRIPT_DIR/build/sgemm" -lm
echo "Built $SCRIPT_DIR/build/sgemm from $IMPL"