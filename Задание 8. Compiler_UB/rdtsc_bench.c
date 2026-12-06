#define _POSIX_C_SOURCE 200809L
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <x86intrin.h>

static inline uint64_t read_tsc_serial(void) {
    uint32_t lo, hi;
    __asm__ volatile("lfence\n\trdtsc" : "=a"(lo), "=d"(hi) :: "memory");
    return ((uint64_t)hi << 32) | lo;
}

static volatile uint64_t sink;

int main(void) {
    const int ITERS = 10000000;
    struct timespec ts0, ts1;

    clock_gettime(CLOCK_MONOTONIC, &ts0);
    uint64_t c0 = read_tsc_serial(), intr0 = __rdtsc();
    for (int i = 0; i < ITERS; ++i) __asm__ volatile("" ::: "memory");
    uint64_t intr1 = __rdtsc(), c1 = read_tsc_serial();
    clock_gettime(CLOCK_MONOTONIC, &ts1);

    double ns = (ts1.tv_sec - ts0.tv_sec) * 1e9 + (ts1.tv_nsec - ts0.tv_nsec);
    printf("Empty loop (%d iters): rdtsc=%llu (%.2f/it) __rdtsc=%llu time=%.2f ms (TSC=%.3f GHz)\n",
           ITERS, (unsigned long long)(c1 - c0), (double)(c1 - c0) / ITERS,
           (unsigned long long)(intr1 - intr0), ns * 1e-6, (double)(c1 - c0) / ns);

    const size_t LEN = 4 * 1024 * 1024;
    uint32_t *next = (uint32_t *)malloc(LEN * sizeof(uint32_t));
    for (size_t i = 0; i < LEN; ++i) next[i] = (uint32_t)((i * 2654435761ULL + 1) & (LEN - 1));

    const int STEPS = 2000000;
    uint32_t idx = 0;
    clock_gettime(CLOCK_MONOTONIC, &ts0);
    uint64_t m0 = read_tsc_serial();
    for (int i = 0; i < STEPS; ++i) idx = next[idx];
    uint64_t m1 = read_tsc_serial();
    clock_gettime(CLOCK_MONOTONIC, &ts1);
    sink = idx;

    double mns = (ts1.tv_sec - ts0.tv_sec) * 1e9 + (ts1.tv_nsec - ts0.tv_nsec);
    printf("Dep-mem loop (%d steps): rdtsc=%llu (%.2f/step) time=%.2f ms (%.2f ns/step, sink=%llu)\n",
           STEPS, (unsigned long long)(m1 - m0), (double)(m1 - m0) / STEPS,
           mns * 1e-6, mns / STEPS, (unsigned long long)sink);
    free(next);
    return 0;
}
