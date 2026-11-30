#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>

#define REP16(s) s; s; s; s; s; s; s; s; s; s; s; s; s; s; s; s

__attribute__((noinline))
static uint64_t lat_imul(uint64_t x, long n) {
    for (long i = 0; i < n; i++) {
        REP16(__asm__ volatile("imul %0, %0" : "+r"(x)));
    }
    return x;
}

__attribute__((noinline))
static uint64_t tp_imul(long n) {
    uint64_t x0 = 1, x1 = 2, x2 = 3, x3 = 4;
    uint64_t x4 = 5, x5 = 6, x6 = 7, x7 = 8;
    for (long i = 0; i < n; i++) {
        __asm__ volatile("imul %0, %0" : "+r"(x0));
        __asm__ volatile("imul %0, %0" : "+r"(x1));
        __asm__ volatile("imul %0, %0" : "+r"(x2));
        __asm__ volatile("imul %0, %0" : "+r"(x3));
        __asm__ volatile("imul %0, %0" : "+r"(x4));
        __asm__ volatile("imul %0, %0" : "+r"(x5));
        __asm__ volatile("imul %0, %0" : "+r"(x6));
        __asm__ volatile("imul %0, %0" : "+r"(x7));
        __asm__ volatile("imul %0, %0" : "+r"(x0));
        __asm__ volatile("imul %0, %0" : "+r"(x1));
        __asm__ volatile("imul %0, %0" : "+r"(x2));
        __asm__ volatile("imul %0, %0" : "+r"(x3));
        __asm__ volatile("imul %0, %0" : "+r"(x4));
        __asm__ volatile("imul %0, %0" : "+r"(x5));
        __asm__ volatile("imul %0, %0" : "+r"(x6));
        __asm__ volatile("imul %0, %0" : "+r"(x7));
    }
    return x0 ^ x1 ^ x2 ^ x3 ^ x4 ^ x5 ^ x6 ^ x7;
}

int main(int argc, char **argv) {
    long n = argc > 1 ? atol(argv[1]) : 100000000;
    int mode = argc > 2 ? atoi(argv[2]) : 1; /* 1 - lat, 2 - tp */
    uint64_t r = 0, t0, t1;

    if (mode == 1) {
        t0 = __rdtsc();
        r = lat_imul(3, n);
        t1 = __rdtsc();
        printf("lat: cycles = %llu, L = %.3f (res=%llu)\n",
               (unsigned long long)(t1 - t0),
               (double)(t1 - t0) / (16.0 * n),
               (unsigned long long)r);
    } else if (mode == 2) {
        t0 = __rdtsc();
        r = tp_imul(n);
        t1 = __rdtsc();
        printf("tp:  cycles = %llu, r = %.3f (res=%llu)\n",
               (unsigned long long)(t1 - t0),
               (double)(t1 - t0) / (16.0 * n),
               (unsigned long long)r);
    }
    return 0;
}