#include <stdint.h>

static inline uint64_t rdtsc_nonvol(void) {
    uint32_t lo, hi;
    __asm__("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t rdtsc_vol_mem(void) {
    uint32_t lo, hi;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi) :: "memory");
    return ((uint64_t)hi << 32) | lo;
}

uint64_t diff_nonvol(int *p) {
    uint64_t t0 = rdtsc_nonvol();
    *p += 1;
    uint64_t t1 = rdtsc_nonvol();
    return t1 - t0;
}

uint64_t diff_vol_mem(int *p) {
    uint64_t t0 = rdtsc_vol_mem();
    *p += 1;
    uint64_t t1 = rdtsc_vol_mem();
    return t1 - t0;
}
