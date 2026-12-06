#define _POSIX_C_SOURCE 200809L
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 100000000ULL
#define RUNS 5

static volatile int32_t sink;

__attribute__((noinline))
int32_t sum_array(const int32_t *arr, size_t n) {
    int32_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        s += arr[i];
    }
    return s;
}

static void sort_d(double *a, int n) {
    for (int i = 0; i < n - 1; ++i)
        for (int j = 0; j < n - 1 - i; ++j)
            if (a[j] > a[j + 1]) { double t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
}

int main(void) {
    int32_t *arr = (int32_t *)malloc(N * sizeof(int32_t));
    if (!arr) return 1;
    for (size_t i = 0; i < N; ++i) {
        arr[i] = (int32_t)(i & 7); /* макс. сумма 3.5e8 < INT32_MAX, нет реального переполнения */
    }

    double ms[RUNS];
    for (int r = 0; r < RUNS; ++r) {
        struct timespec t0, t1;
        clock_gettime(CLOCK_MONOTONIC, &t0);
        sink = sum_array(arr, N);
        clock_gettime(CLOCK_MONOTONIC, &t1);
        ms[r] = (double)(t1.tv_sec - t0.tv_sec) * 1e3
              + (double)(t1.tv_nsec - t0.tv_nsec) * 1e-6;
    }

    printf("runs=[");
    for (int r = 0; r < RUNS; ++r) printf("%.2f%s", ms[r], r + 1 < RUNS ? ", " : "");
    sort_d(ms, RUNS);
    printf("] median=%.2f ms (sink=%d)\n", ms[RUNS / 2], (int)sink);
    free(arr);
    return 0;
}
