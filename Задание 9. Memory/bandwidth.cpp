#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

__attribute__((noinline))
uint64_t bench_read(const uint64_t* __restrict a, size_t n) {
    uint64_t s0[4] = {}, s1[4] = {}, s2[4] = {}, s3[4] = {};
    for (size_t i = 0; i < n; i += 16) {
        for (int k = 0; k < 4; ++k) s0[k] += a[i + k];
        for (int k = 0; k < 4; ++k) s1[k] += a[i + 4 + k];
        for (int k = 0; k < 4; ++k) s2[k] += a[i + 8 + k];
        for (int k = 0; k < 4; ++k) s3[k] += a[i + 12 + k];
    }
    uint64_t sum = 0;
    for (int k = 0; k < 4; ++k) sum += s0[k] + s1[k] + s2[k] + s3[k];
    return sum;
}

__attribute__((noinline))
void bench_write(uint64_t* __restrict a, size_t n, uint64_t seed) {
    for (size_t i = 0; i < n; ++i) {
        a[i] = seed + i;
    }
}

int main(int argc, char** argv) {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    size_t kb = (argc > 1) ? std::stoull(argv[1]) : 262144ULL;
    size_t bytes = kb * 1024ULL;
    size_t n = bytes / sizeof(uint64_t);

    uint64_t* a = static_cast<uint64_t*>(_aligned_malloc(bytes, 64));
    if (!a) {
        std::fprintf(stderr, "alloc failed for %zu KB\n", kb);
        return 1;
    }

    volatile uint64_t sink = 0;

    // Warmup & commit physical pages (avoid Windows shared zero page)
    bench_write(a, n, 12345ULL);
    sink ^= bench_read(a, n);

    // Choose repetitions so each run takes ~0.15-0.25 s
    double target_bytes = (kb <= 512) ? 4.0e9 : 2.0e9;
    size_t reps = static_cast<size_t>(target_bytes / static_cast<double>(bytes));
    if (reps < 3) reps = 3;
    if (reps > 500000) reps = 500000;

    // 1. Read benchmark (best of 5 runs)
    double best_r = 1e30;
    for (int r = 0; r < 5; ++r) {
        double t0 = now_sec();
        uint64_t acc = 0;
        for (size_t k = 0; k < reps; ++k) {
            acc += bench_read(a, n);
            asm volatile("" : : "r"(acc) : "memory");
        }
        double dt = now_sec() - t0;
        sink ^= acc;
        if (dt < best_r) best_r = dt;
    }

    // 2. Write benchmark (best of 5 runs)
    double best_w = 1e30;
    for (int r = 0; r < 5; ++r) {
        double t0 = now_sec();
        for (size_t k = 0; k < reps; ++k) {
            bench_write(a, n, static_cast<uint64_t>(r * 1000000ULL + k));
            asm volatile("" : : "r"(a) : "memory");
        }
        double dt = now_sec() - t0;
        sink ^= a[0];
        if (dt < best_w) best_w = dt;
    }

    double total_gb = (static_cast<double>(bytes) * static_cast<double>(reps)) / 1e9;
    double read_gbs  = total_gb / best_r;
    double write_gbs = total_gb / best_w;

    std::printf("%zu,%zu,%.2f,%.2f,%zu\n", kb, bytes, read_gbs, write_gbs, reps);

    _aligned_free(a);
    return 0;
}
