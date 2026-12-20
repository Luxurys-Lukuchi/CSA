#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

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
void matmul_ijk(float* __restrict C, const float* __restrict A, const float* __restrict B, int n) {
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            float s = 0.0f;
            for (int k = 0; k < n; ++k) {
                s += A[static_cast<size_t>(i) * n + k] * B[static_cast<size_t>(k) * n + j];
            }
            C[static_cast<size_t>(i) * n + j] = s;
        }
    }
}

__attribute__((noinline))
void matmul_ikj(float* __restrict C, const float* __restrict A, const float* __restrict B, int n) {
    std::memset(C, 0, static_cast<size_t>(n) * n * sizeof(float));
    for (int i = 0; i < n; ++i) {
        float* crow = C + static_cast<size_t>(i) * n;
        for (int k = 0; k < n; ++k) {
            float aik = A[static_cast<size_t>(i) * n + k];
            const float* brow = B + static_cast<size_t>(k) * n;
            for (int j = 0; j < n; ++j) {
                crow[j] += aik * brow[j];
            }
        }
    }
}

int main(int argc, char** argv) {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    constexpr int N = 1024;
    constexpr size_t COUNT = static_cast<size_t>(N) * N;
    constexpr size_t BYTES = COUNT * sizeof(float); // 4 MB per matrix

    float* A = static_cast<float*>(_aligned_malloc(BYTES, 64));
    float* B = static_cast<float*>(_aligned_malloc(BYTES, 64));
    float* C = static_cast<float*>(_aligned_malloc(BYTES, 64));
    float* Cref = static_cast<float*>(_aligned_malloc(BYTES, 64));
    if (!A || !B || !C || !Cref) return 1;

    for (size_t i = 0; i < COUNT; ++i) {
        A[i] = static_cast<float>((i * 1315423911u) & 255u) * 0.01f;
        B[i] = static_cast<float>(((i + 7) * 2654435761u) & 255u) * 0.01f;
        C[i] = 0.0f;
        Cref[i] = 0.0f;
    }

    // Single-mode run for AMD uProf
    if (argc >= 2) {
        const char* mode = argv[1];
        int reps = (argc >= 3) ? std::atoi(argv[2]) : 1;
        for (int r = 0; r < reps; ++r) {
            if (std::strcmp(mode, "ijk") == 0) matmul_ijk(C, A, B, N);
            else matmul_ikj(C, A, B, N);
            asm volatile("" : : "r"(C) : "memory");
        }
        std::printf("done %s reps=%d chk=%.3f\n", mode, reps, C[12345]);
        _aligned_free(A); _aligned_free(B); _aligned_free(C); _aligned_free(Cref);
        return 0;
    }

    // Benchmark both modes (best of 3)
    double best_ijk = 1e30, best_ikj = 1e30;
    for (int r = 0; r < 3; ++r) {
        double t0 = now_sec();
        matmul_ijk(Cref, A, B, N);
        double dt = now_sec() - t0;
        if (dt < best_ijk) best_ijk = dt;
    }
    matmul_ikj(C, A, B, N); // warmup
    for (int r = 0; r < 5; ++r) {
        double t0 = now_sec();
        matmul_ikj(C, A, B, N);
        double dt = now_sec() - t0;
        if (dt < best_ikj) best_ikj = dt;
    }

    double max_diff = 0.0;
    for (size_t i = 0; i < COUNT; ++i) {
        double d = std::fabs(static_cast<double>(C[i]) - static_cast<double>(Cref[i]));
        if (d > max_diff) max_diff = d;
    }

    double flops = 2.0 * static_cast<double>(N) * N * N;
    std::printf("order,n,time_ms,gflops,speedup,max_diff\n");
    std::printf("ijk,%d,%.2f,%.2f,1.00,%.6f\n", N, best_ijk * 1e3, flops / best_ijk / 1e9, max_diff);
    std::printf("ikj,%d,%.2f,%.2f,%.2f,%.6f\n", N, best_ikj * 1e3, flops / best_ikj / 1e9, best_ijk / best_ikj, max_diff);

    _aligned_free(A); _aligned_free(B); _aligned_free(C); _aligned_free(Cref);
    return 0;
}
