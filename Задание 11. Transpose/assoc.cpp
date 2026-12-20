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
size_t chase(const size_t* p, size_t start, size_t steps) {
    size_t idx = start;
    for (size_t i = 0; i < steps; ++i) {
        idx = p[idx];
    }
    return idx;
}

static double bench_assoc(size_t k, size_t stride_bytes) {
    size_t step = stride_bytes / sizeof(size_t);
    size_t total_bytes = (k + 2) * stride_bytes;
    size_t* p = static_cast<size_t*>(_aligned_malloc(total_bytes, 4096));
    if (!p) return -1.0;

    // Build cyclic pointer-chasing chain of length k with given stride
    for (size_t i = 0; i < k; ++i) {
        size_t cur = i * step;
        size_t nxt = ((i + 1) % k) * step;
        p[cur] = nxt;
    }

    volatile size_t sink = 0;
    // Warmup
    size_t idx = chase(p, 0, k * 1000ULL);
    sink ^= idx;

    constexpr size_t steps = 20000000ULL;
    double best = 1e30;
    for (int r = 0; r < 5; ++r) {
        double t0 = now_sec();
        idx = chase(p, idx, steps);
        double dt = now_sec() - t0;
        sink ^= idx;
        if (dt < best) best = dt;
    }

    _aligned_free(p);
    return best * 1e9 / static_cast<double>(steps);
}

int main() {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);
    std::printf("k,ns_4096,ns_4160,cyc_4096,cyc_4160\n");
    for (size_t k = 1; k <= 20; ++k) {
        double t4096 = bench_assoc(k, 4096);
        double t4160 = bench_assoc(k, 4096 + 64);
        std::printf("%zu,%.3f,%.3f,%.2f,%.2f\n", k, t4096, t4160, t4096 * 3.96, t4160 * 3.96);
    }
    return 0;
}
