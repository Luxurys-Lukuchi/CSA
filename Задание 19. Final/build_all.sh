#!/usr/bin/env bash
set -euo pipefail
mkdir -p build
FLAGS="-O3 -march=native -mavx2 -mfma -fopenmp -std=c17 -Wall -Wextra -Wpedantic"

gcc $FLAGS src/main.c src/v0_ijk.c               -o build/sgemm_v0  -lm
gcc $FLAGS src/main.c src/v1_ikj.c               -o build/sgemm_v1  -lm
gcc $FLAGS src/main.c src/v2_blocked.c           -o build/sgemm_v2  -lm
gcc $FLAGS src/main.c src/v3a_avx2_nopack.c      -o build/sgemm_v3a -lm
gcc $FLAGS src/main.c src/v3_avx2_pack.c         -o build/sgemm_v3  -lm
gcc $FLAGS src/main.c src/v4_omp_avx2.c          -o build/sgemm_v4  -lm
gcc $FLAGS src/main.c src/v5_omp_tuned.c         -o build/sgemm_v5  -lm
gcc $FLAGS src/main.c src/v6_omp_private_packA.c -o build/sgemm_v6  -lm
gcc $FLAGS src/bw_bench.c                        -o build/bw_bench  -lm

# Ассемблер финальной v6 (с -fno-inline-functions для наглядного листинга kernel_6x16 и реальный -O3)
gcc $FLAGS -S src/v6_omp_private_packA.c -o build/v6.s

chmod +x build.sh run.sh
./build.sh
echo "ALL_BUILT_OK"