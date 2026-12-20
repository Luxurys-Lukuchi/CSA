#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

static uint64_t rng_state = 88172645463325252ULL;
static inline uint64_t rng_next() {
    rng_state ^= rng_state << 13;
    rng_state ^= rng_state >> 7;
    rng_state ^= rng_state << 17;
    return rng_state;
}

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

__attribute__((noinline))
size_t chase(const size_t* p, size_t start, size_t steps) {
    size_t i = start;
    for (size_t k = 0; k < steps; ++k) {
        i = p[i];
    }
    return i;
}

static double measure_mode(const size_t* p, size_t n, double target_sec, int runs, size_t& used_steps) {
    volatile size_t sink = 0;

    // Warmup: traverse entire array once (populates caches / resolves page faults)
    size_t idx = chase(p, 0, n);
    sink ^= idx;

    // Short calibration to choose steps so each run takes ~target_sec
    size_t cal_steps = (n < 65536) ? 200000ULL : 50000ULL;
    double t0 = now_sec();
    idx = chase(p, idx, cal_steps);
    double cal_dt = now_sec() - t0;
    sink ^= idx;

    if (cal_dt < 1e-6) cal_dt = 1e-6;
    size_t steps = static_cast<size_t>(cal_steps * (target_sec / cal_dt));
    if (steps < 200000ULL) steps = 200000ULL;
    if (steps > 150000000ULL) steps = 150000000ULL;
    used_steps = steps;

    double best = 1e30;
    for (int r = 0; r < runs; ++r) {
        t0 = now_sec();
        idx = chase(p, idx, steps);
        double dt = now_sec() - t0;
        sink ^= idx;
        if (dt < best) best = dt;
    }
    return best * 1e9 / static_cast<double>(steps);
}

int main(int argc, char** argv) {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    size_t kb = (argc > 1) ? std::stoull(argv[1]) : 1024ULL;
    size_t bytes = kb * 1024ULL;
    size_t n = bytes / sizeof(size_t);

    size_t* p = static_cast<size_t*>(_aligned_malloc(bytes, 4096));
    if (!p) {
        std::fprintf(stderr, "alloc failed for %zu KB\n", kb);
        return 1;
    }

    // 1. Random cyclic permutation (Sattolo's algorithm)
    rng_state = 88172645463325252ULL ^ bytes;
    for (size_t i = 0; i < n; ++i) p[i] = i;
    for (size_t i = n - 1; i > 0; --i) {
        size_t j = static_cast<size_t>(rng_next() % i);
        size_t tmp = p[i];
        p[i] = p[j];
        p[j] = tmp;
    }
    size_t steps_rnd = 0;
    double ns_rnd = measure_mode(p, n, 0.25, 5, steps_rnd);

    // 2. Sequential cyclic traversal (demonstrates hardware prefetcher)
    for (size_t i = 0; i < n; ++i) p[i] = (i + 1 == n) ? 0 : (i + 1);
    size_t steps_seq = 0;
    double ns_seq = measure_mode(p, n, 0.15, 3, steps_seq);

    // Cycles estimated at Boost ~3.96 GHz (measured on this Ryzen 5 4600H)
    double cyc_rnd = ns_rnd * 3.96;
    double cyc_seq = ns_seq * 3.96;

    std::printf("%zu,%zu,%.3f,%.2f,%.3f,%.2f,%zu\n",
                kb, bytes, ns_rnd, cyc_rnd, ns_seq, cyc_seq, steps_rnd);

    _aligned_free(p);
    return 0;
}
