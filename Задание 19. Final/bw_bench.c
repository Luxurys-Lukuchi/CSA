#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#ifdef _OPENMP
#include <omp.h>
#endif

static double now_sec(void) {
#ifdef _OPENMP
    return omp_get_wtime();
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
#endif
}

static int cmp_d(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

int main(void) {
    const size_t N = 16u * 1024u * 1024u; /* 64 МБ на массив -> 192 МБ всего, мимо L3 */
    const int RUNS = 7;
    float *a = (float *)aligned_alloc(64, N * sizeof(float));
    float *b = (float *)aligned_alloc(64, N * sizeof(float));
    float *c = (float *)aligned_alloc(64, N * sizeof(float));
    if (!a || !b || !c) return 2;

    #pragma omp parallel for schedule(static)
    for (size_t i = 0; i < N; i++) {
        a[i] = 0.0f;
        b[i] = 1.0f + (float)(i & 255) * 0.001f;
        c[i] = 2.0f - (float)(i & 127) * 0.001f;
    }

    const float scalar = 3.0f;
    double times[RUNS];
    for (int r = 0; r < RUNS; r++) {
        double t0 = now_sec();
        #pragma omp parallel for schedule(static)
        for (size_t i = 0; i < N; i++) {
            a[i] = b[i] + scalar * c[i];
        }
        times[r] = now_sec() - t0;
    }

    qsort(times, RUNS, sizeof(double), cmp_d);
    double med = times[RUNS / 2];
    double min_t = times[0];
    /* Triad: 2 чтения (b, c) + 1 запись (a) = 12 байт на элемент (или 16 с RFO) */
    double bytes_app = (double)N * 3.0 * sizeof(float);
    double bytes_rfo = (double)N * 4.0 * sizeof(float);
    int threads = 1;
#ifdef _OPENMP
    threads = omp_get_max_threads();
#endif
    printf("STREAM_Triad threads=%d N=%zu median_s=%.6f BW_app_GBs=%.2f BW_with_RFO_GBs=%.2f BW_peak_app=%.2f check=%.3f\n",
           threads, N, med, bytes_app / (med * 1e9), bytes_rfo / (med * 1e9),
           bytes_app / (min_t * 1e9), a[N / 2]);

    free(a); free(b); free(c);
    return 0;
}