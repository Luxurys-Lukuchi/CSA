#define _POSIX_C_SOURCE 200809L
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#ifdef _OPENMP
#include <omp.h>
#endif

#include "sgemm.h"

static double now_sec(void) {
#ifdef _OPENMP
    return omp_get_wtime();
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
#endif
}

static float *alloc_aligned_f32(size_t count, void **raw_out) {
    size_t bytes = count * sizeof(float) + 64u;
    void *raw = malloc(bytes);
    if (!raw) {
        *raw_out = NULL;
        return NULL;
    }
    uintptr_t addr = (uintptr_t)raw;
    uintptr_t aligned = (addr + 63u) & ~(uintptr_t)63u;
    *raw_out = raw;
    return (float *)aligned;
}

static int read_matrix(const char *path, float *buf, size_t count) {
    FILE *f = fopen(path, "rb");
    if (!f) {
        fprintf(stderr, "Error: cannot open input file '%s'\n", path);
        return -1;
    }
    size_t got = fread(buf, sizeof(float), count, f);
    int extra = fgetc(f);
    fclose(f);
    if (got != count || extra != EOF) {
        fprintf(stderr, "Error: file '%s' size mismatch (expected %llu floats)\n",
                path, (unsigned long long)count);
        return -1;
    }
    return 0;
}

static int write_matrix(const char *path, const float *buf, size_t count) {
    FILE *f = fopen(path, "wb");
    if (!f) {
        fprintf(stderr, "Error: cannot open output file '%s'\n", path);
        return -1;
    }
    size_t put = fwrite(buf, sizeof(float), count, f);
    if (fclose(f) != 0 || put != count) {
        fprintf(stderr, "Error: failed writing '%s'\n", path);
        return -1;
    }
    return 0;
}

static int cmp_double(const void *a, const void *b) {
    double x = *(const double *)a;
    double y = *(const double *)b;
    return (x > y) - (x < y);
}

static uint32_t xorshift32(uint32_t *state) {
    uint32_t x = *state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    *state = x;
    return x;
}

static void fill_random(float *M, size_t count, uint32_t seed) {
    uint32_t st = seed ? seed : 12345u;
    for (size_t i = 0; i < count; i++) {
        uint32_t r = xorshift32(&st);
        M[i] = ((float)(r & 0xFFFFu) / 32767.5f) - 1.0f;
    }
}

static int run_bench(int n, int warmup, int runs, uint32_t seed) {
    if (n <= 0 || warmup < 0 || runs <= 0) {
        fprintf(stderr, "Invalid bench arguments\n");
        return 2;
    }
    size_t count = (size_t)n * (size_t)n;
    void *rawA = NULL, *rawB = NULL, *rawC = NULL;
    float *A = alloc_aligned_f32(count, &rawA);
    float *B = alloc_aligned_f32(count, &rawB);
    float *C = alloc_aligned_f32(count, &rawC);
    double *times = (double *)malloc((size_t)runs * sizeof(double));
    if (!A || !B || !C || !times) {
        fprintf(stderr, "Allocation failed\n");
        free(rawA); free(rawB); free(rawC); free(times);
        return 2;
    }

    fill_random(A, count, seed);
    fill_random(B, count, seed ^ 0x9E3779B9u);
    memset(C, 0, count * sizeof(float));

    for (int w = 0; w < warmup; w++) {
        sgemm_compute(n, A, B, C);
    }

    for (int r = 0; r < runs; r++) {
        double t0 = now_sec();
        sgemm_compute(n, A, B, C);
        times[r] = now_sec() - t0;
    }

    double checksum = 0.0;
    for (size_t i = 0; i < count; i += (count > 1024 ? count / 1024 : 1)) {
        checksum += (double)C[i];
    }

    double *sorted = (double *)malloc((size_t)runs * sizeof(double));
    memcpy(sorted, times, (size_t)runs * sizeof(double));
    qsort(sorted, (size_t)runs, sizeof(double), cmp_double);

    double med = (runs % 2) ? sorted[runs / 2]
                            : 0.5 * (sorted[runs / 2 - 1] + sorted[runs / 2]);
    double q1 = sorted[runs / 4];
    double q3 = sorted[(3 * runs) / 4];
    double iqr = q3 - q1;

    double mean = 0.0;
    for (int r = 0; r < runs; r++) mean += times[r];
    mean /= runs;
    double var = 0.0;
    if (runs > 1) {
        for (int r = 0; r < runs; r++) {
            double d = times[r] - mean;
            var += d * d;
        }
        var /= (runs - 1);
    }
    double cv = (mean > 0.0) ? (100.0 * sqrt(var) / mean) : 0.0;

    double flops = 2.0 * (double)n * (double)n * (double)n;
    double gflops_med = flops / (med * 1e9);
    double gflops_max = flops / (sorted[0] * 1e9);

    int threads = 1;
#ifdef _OPENMP
    threads = omp_get_max_threads();
#endif

    printf("version=%s n=%d threads=%d warmup=%d runs=%d median_s=%.6f min_s=%.6f max_s=%.6f iqr_s=%.6f cv_pct=%.2f gflops_med=%.3f gflops_max=%.3f checksum=%.6f\n",
           sgemm_version_name(), n, threads, warmup, runs,
           med, sorted[0], sorted[runs - 1], iqr, cv, gflops_med, gflops_max, checksum);
    printf("raw_s=");
    for (int r = 0; r < runs; r++) {
        printf("%s%.6f", r ? "," : "", times[r]);
    }
    printf("\n");

    free(sorted);
    free(times);
    free(rawA);
    free(rawB);
    free(rawC);
    return 0;
}

static int run_profile(int n, int iters, uint32_t seed) {
    if (n <= 0 || iters <= 0) return 2;
    size_t count = (size_t)n * (size_t)n;
    void *rawA = NULL, *rawB = NULL, *rawC = NULL;
    float *A = alloc_aligned_f32(count, &rawA);
    float *B = alloc_aligned_f32(count, &rawB);
    float *C = alloc_aligned_f32(count, &rawC);
    if (!A || !B || !C) {
        free(rawA); free(rawB); free(rawC);
        return 2;
    }
    fill_random(A, count, seed);
    fill_random(B, count, seed ^ 0x9E3779B9u);
    memset(C, 0, count * sizeof(float));

    double t0 = now_sec();
    for (int i = 0; i < iters; i++) {
        sgemm_compute(n, A, B, C);
    }
    double dt = now_sec() - t0;
    printf("profile version=%s n=%d iters=%d total_s=%.6f per_iter_s=%.6f gflops=%.3f c0=%.6f\n",
           sgemm_version_name(), n, iters, dt, dt / iters,
           (2.0 * (double)n * (double)n * (double)n * iters) / (dt * 1e9), C[0]);

    free(rawA); free(rawB); free(rawC);
    return 0;
}

int main(int argc, char **argv) {
    if (argc >= 2 && strcmp(argv[1], "--bench") == 0) {
        int n = (argc > 2) ? atoi(argv[2]) : 1024;
        int warmup = (argc > 3) ? atoi(argv[3]) : 2;
        int runs = (argc > 4) ? atoi(argv[4]) : 7;
        uint32_t seed = (argc > 5) ? (uint32_t)strtoul(argv[5], NULL, 10) : 12345u;
        return run_bench(n, warmup, runs, seed);
    }
    if (argc >= 2 && strcmp(argv[1], "--profile") == 0) {
        int n = (argc > 2) ? atoi(argv[2]) : 1024;
        int iters = (argc > 3) ? atoi(argv[3]) : 5;
        return run_profile(n, iters, 12345u);
    }
    if (argc != 5) {
        fprintf(stderr, "Usage:\n  %s N A.bin B.bin C.bin\n  %s --bench N [warmup] [runs] [seed]\n  %s --profile N [iters]\n",
                argv[0], argv[0], argv[0]);
        return 2;
    }

    int n = atoi(argv[1]);
    if (n <= 0) {
        fprintf(stderr, "Error: N must be positive\n");
        return 2;
    }
    size_t count = (size_t)n * (size_t)n;
    void *rawA = NULL, *rawB = NULL, *rawC = NULL;
    float *A = alloc_aligned_f32(count, &rawA);
    float *B = alloc_aligned_f32(count, &rawB);
    float *C = alloc_aligned_f32(count, &rawC);
    if (!A || !B || !C) {
        fprintf(stderr, "Error: out of memory for N=%d\n", n);
        free(rawA); free(rawB); free(rawC);
        return 2;
    }

    int rc = 0;
    if (read_matrix(argv[2], A, count) != 0 || read_matrix(argv[3], B, count) != 0) {
        rc = 1;
    } else {
        sgemm_compute(n, A, B, C);
        if (write_matrix(argv[4], C, count) != 0) {
            rc = 1;
        }
    }

    free(rawA);
    free(rawB);
    free(rawC);
    return rc;
}