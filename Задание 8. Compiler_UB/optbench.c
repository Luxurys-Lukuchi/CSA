#define _POSIX_C_SOURCE 200809L
#include <stdint.h>
#include <stdio.h>
#include <time.h>

#define N 1000000
#define RUNS 5

static int32_t a[N];
static int32_t b[N];
static int32_t c[N];
static volatile int32_t sink;

__attribute__((noinline))
void add_arrays(int32_t *x, const int32_t *y, const int32_t *z, size_t n) {
    for (size_t i = 0; i < n; ++i) {
        x[i] = y[i] + z[i];
    }
}

static void sort_doubles(double *arr, int n) {
    for (int i = 0; i < n - 1; ++i) {
        for (int j = 0; j < n - 1 - i; ++j) {
            if (arr[j] > arr[j + 1]) {
                double t = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = t;
            }
        }
    }
}

int main(void) {
    for (size_t i = 0; i < N; ++i) {
        a[i] = 0;
        b[i] = (int32_t)(i & 1023);
        c[i] = (int32_t)((i * 3) & 1023);
    }

    double ns_per_elem[RUNS];
    for (int r = 0; r < RUNS; ++r) {
        b[0] = r;
        struct timespec t0, t1;
        clock_gettime(CLOCK_MONOTONIC, &t0);
        add_arrays(a, b, c, N);
        clock_gettime(CLOCK_MONOTONIC, &t1);

        sink = a[N - 1];
        double elapsed_ns = (double)(t1.tv_sec - t0.tv_sec) * 1e9
                          + (double)(t1.tv_nsec - t0.tv_nsec);
        ns_per_elem[r] = elapsed_ns / (double)N;
    }

    printf("runs=[");
    for (int r = 0; r < RUNS; ++r) {
        printf("%.4f%s", ns_per_elem[r], r + 1 < RUNS ? ", " : "");
    }
    sort_doubles(ns_per_elem, RUNS);
    printf("] median=%.4f ns/elem min=%.4f ns/elem (sink=%d)\n",
           ns_per_elem[RUNS / 2], ns_per_elem[0], (int)sink);
    return 0;
}
