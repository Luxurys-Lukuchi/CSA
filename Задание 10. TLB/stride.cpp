#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>

static constexpr size_t BYTES = 256ULL * 1024ULL * 1024ULL;

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

__attribute__((noinline))
uint64_t scan_stride(const uint8_t* a, size_t bytes, size_t start, size_t stride) {
    uint64_t s = 0;
    for (size_t i = start; i < bytes; i += stride) {
        s += a[i];
    }
    return s;
}

int main(int argc, char** argv) {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    size_t stride = (argc > 1) ? std::stoull(argv[1]) : 64ULL;
    uint8_t* a = static_cast<uint8_t*>(_aligned_malloc(BYTES, 4096));
    if (!a) return 1;

    // Warmup & touch all physical pages
    for (size_t i = 0; i < BYTES; ++i) a[i] = static_cast<uint8_t>(i);

    volatile uint64_t sink = 0;
    double best = 1e30;
    // Shift starting offset by 64B between runs when stride >= 512 so runs don't reuse L3 lines
    for (int r = 0; r < 5; ++r) {
        size_t start = (stride >= 512) ? (static_cast<size_t>(r) * 64ULL) % stride : 0ULL;
        double t0 = now_sec();
        uint64_t s = scan_stride(a, BYTES, start, stride);
        double t = now_sec() - t0;
        sink ^= s;
        if (t < best) best = t;
    }

    double accesses = static_cast<double>(BYTES) / static_cast<double>(stride);
    double ns_per_access = best * 1e9 / accesses;
    double eff_gbps = static_cast<double>(BYTES) / best / 1e9;
    std::printf("%zu,%.3f,%.2f\n", stride, ns_per_access, eff_gbps);

    _aligned_free(a);
    return 0;
}
