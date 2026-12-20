#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

__attribute__((noinline))
void transpose_naive(float* __restrict dst, const float* __restrict src, int n) {
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            dst[static_cast<size_t>(j) * n + i] = src[static_cast<size_t>(i) * n + j];
        }
    }
}

__attribute__((noinline))
void transpose_block(float* __restrict dst, const float* __restrict src, int n, int b) {
    for (int ii = 0; ii < n; ii += b) {
        int i_end = std::min(ii + b, n);
        for (int jj = 0; jj < n; jj += b) {
            int j_end = std::min(jj + b, n);
            for (int i = ii; i < i_end; ++i) {
                const float* srow = src + static_cast<size_t>(i) * n;
                for (int j = jj; j < j_end; ++j) {
                    dst[static_cast<size_t>(j) * n + i] = srow[j];
                }
            }
        }
    }
}

static void transpose_rec_impl(float* __restrict dst, const float* __restrict src,
                               int n, int r0, int r1, int c0, int c1) {
    int dr = r1 - r0;
    int dc = c1 - c0;
    if (dr <= 32 && dc <= 32) {
        for (int i = r0; i < r1; ++i) {
            const float* srow = src + static_cast<size_t>(i) * n;
            for (int j = c0; j < c1; ++j) {
                dst[static_cast<size_t>(j) * n + i] = srow[j];
            }
        }
        return;
    }
    if (dr >= dc) {
        int rm = r0 + dr / 2;
        transpose_rec_impl(dst, src, n, r0, rm, c0, c1);
        transpose_rec_impl(dst, src, n, rm, r1, c0, c1);
    } else {
        int cm = c0 + dc / 2;
        transpose_rec_impl(dst, src, n, r0, r1, c0, cm);
        transpose_rec_impl(dst, src, n, r0, r1, cm, c1);
    }
}

__attribute__((noinline))
void transpose_rec(float* __restrict dst, const float* __restrict src, int n) {
    transpose_rec_impl(dst, src, n, 0, n, 0, n);
}

static bool verify(const float* dst, const float* src, int n) {
    for (int i = 0; i < n; i += 17) {
        for (int j = 0; j < n; j += 19) {
            if (dst[static_cast<size_t>(j) * n + i] != src[static_cast<size_t>(i) * n + j]) {
                return false;
            }
        }
    }
    return true;
}

template <typename Fn>
static double bench(Fn fn, float* dst, const float* src, int n, int runs) {
    fn(dst, src, n); // warmup
    double best = 1e30;
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        fn(dst, src, n);
        double dt = now_sec() - t0;
        asm volatile("" : : "r"(dst) : "memory");
        if (dt < best) best = dt;
    }
    return best;
}

int main(int argc, char** argv) {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    constexpr int N = 4096;
    constexpr size_t COUNT = static_cast<size_t>(N) * N;
    constexpr size_t BYTES = COUNT * sizeof(float); // 64 MB

    float* src = static_cast<float*>(_aligned_malloc(BYTES, 64));
    float* dst = static_cast<float*>(_aligned_malloc(BYTES, 64));
    if (!src || !dst) return 1;

    for (size_t i = 0; i < COUNT; ++i) {
        src[i] = static_cast<float>((i * 2654435761u) & 0xFFFFu) * 0.001f;
        dst[i] = 0.0f;
    }

    // Optional single-mode execution for hardware profiler (AMD uProf)
    if (argc >= 2) {
        const char* mode = argv[1];
        int reps = (argc >= 3) ? std::atoi(argv[2]) : 10;
        int b = (argc >= 4) ? std::atoi(argv[3]) : 32;
        for (int r = 0; r < reps; ++r) {
            if (std::strcmp(mode, "naive") == 0) transpose_naive(dst, src, N);
            else if (std::strcmp(mode, "block") == 0) transpose_block(dst, src, N, b);
            else if (std::strcmp(mode, "rec") == 0) transpose_rec(dst, src, N);
            asm volatile("" : : "r"(dst) : "memory");
        }
        std::printf("done %s reps=%d b=%d chk=%.1f\n", mode, reps, b, dst[12345]);
        _aligned_free(src);
        _aligned_free(dst);
        return 0;
    }

    // Full sweep
    std::printf("method,b,time_ms,eff_bw_gbs,speedup\n");

    double t_naive = bench(transpose_naive, dst, src, N, 5);
    if (!verify(dst, src, N)) { std::fprintf(stderr, "naive verify failed!\n"); return 2; }
    // Read 64 MB + Write 64 MB = 128 MB logical traffic
    double logical_gb = (2.0 * static_cast<double>(BYTES)) / 1e9;
    std::printf("naive,0,%.2f,%.2f,1.00\n", t_naive * 1e3, logical_gb / t_naive);

    const int blocks[] = {4, 8, 13, 16, 24, 32, 37, 48, 64, 96, 100, 128, 192, 256, 300, 512};
    for (int b : blocks) {
        double tb = bench([b](float* d, const float* s, int n) { transpose_block(d, s, n, b); },
                          dst, src, N, 5);
        if (!verify(dst, src, N)) { std::fprintf(stderr, "block %d verify failed!\n", b); return 2; }
        std::printf("block,%d,%.2f,%.2f,%.2f\n", b, tb * 1e3, logical_gb / tb, t_naive / tb);
    }

    double t_rec = bench(transpose_rec, dst, src, N, 5);
    if (!verify(dst, src, N)) { std::fprintf(stderr, "rec verify failed!\n"); return 2; }
    std::printf("rec,32,%.2f,%.2f,%.2f\n", t_rec * 1e3, logical_gb / t_rec, t_naive / t_rec);

    _aligned_free(src);
    _aligned_free(dst);
    return 0;
}
