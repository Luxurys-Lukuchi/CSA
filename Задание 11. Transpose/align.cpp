#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>
#include <immintrin.h>

#include <chrono>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

struct BadOrder   { char a; double b; char c; int d; };
struct GoodOrder  { double b; int d; char a; char c; };
struct PointAoS   { float x, y, z; };
struct SmallMix   { char a; short b; char c; };
struct alignas(64) CacheAligned { float x, y, z; };
struct __attribute__((packed)) PackedBad { char a; double b; char c; int d; };

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

// Sum N floats using AVX2 unaligned loads (tests 64B cache-line splits!)
__attribute__((noinline))
float sum_avx2_raw(const uint8_t* ptr, size_t n_floats) {
    __m256 a0 = _mm256_setzero_ps();
    __m256 a1 = _mm256_setzero_ps();
    __m256 a2 = _mm256_setzero_ps();
    __m256 a3 = _mm256_setzero_ps();
    size_t bytes = n_floats * sizeof(float);
    for (size_t off = 0; off + 128 <= bytes; off += 128) {
        a0 = _mm256_add_ps(a0, _mm256_loadu_ps(reinterpret_cast<const float*>(ptr + off)));
        a1 = _mm256_add_ps(a1, _mm256_loadu_ps(reinterpret_cast<const float*>(ptr + off + 32)));
        a2 = _mm256_add_ps(a2, _mm256_loadu_ps(reinterpret_cast<const float*>(ptr + off + 64)));
        a3 = _mm256_add_ps(a3, _mm256_loadu_ps(reinterpret_cast<const float*>(ptr + off + 96)));
    }
    __m256 s = _mm256_add_ps(_mm256_add_ps(a0, a1), _mm256_add_ps(a2, a3));
    alignas(32) float tmp[8];
    _mm256_store_ps(tmp, s);
    return tmp[0]+tmp[1]+tmp[2]+tmp[3]+tmp[4]+tmp[5]+tmp[6]+tmp[7];
}

static void bench_level(const char* level, size_t bytes, size_t reps) {
    // Allocate 64B-aligned base with extra 128 bytes for arbitrary misalignment offsets
    uint8_t* base = static_cast<uint8_t*>(_aligned_malloc(bytes + 128, 64));
    if (!base) return;
    size_t n_floats = bytes / sizeof(float);

    const size_t offsets[] = {0, 1, 4, 16, 32, 60};
    double base_bw = 0.0;

    for (size_t off : offsets) {
        uint8_t* p = base + off;
        // Initialize floats at misaligned address safely via memcpy
        for (size_t i = 0; i < n_floats; ++i) {
            float v = static_cast<float>(i & 255) * 0.01f;
            std::memcpy(p + i * 4, &v, 4);
        }

        volatile float sink = sum_avx2_raw(p, n_floats);
        double best = 1e30;
        for (int r = 0; r < 7; ++r) {
            double t0 = now_sec();
            float acc = 0.0f;
            for (size_t k = 0; k < reps; ++k) {
                acc += sum_avx2_raw(p, n_floats);
                asm volatile("" : : "x"(acc) : "memory");
            }
            double dt = now_sec() - t0;
            sink += acc;
            if (dt < best) best = dt;
        }
        double total_gb = (static_cast<double>(bytes) * reps) / 1e9;
        double bw = total_gb / best;
        if (off == 0) base_bw = bw;
        double ratio = bw / base_bw;
        std::printf("%s,%zu,%zu,%.2f,%.3f\n", level, bytes / 1024, off, bw, ratio);
    }
    _aligned_free(base);
}

int main() {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    std::printf("=== STRUCT LAYOUT ===\n");
    std::printf("struct,sizeof,alignof,sum_fields,padding_bytes\n");
    std::printf("BadOrder,%zu,%zu,14,%zu\n",     sizeof(BadOrder),     alignof(BadOrder),     sizeof(BadOrder) - 14);
    std::printf("GoodOrder,%zu,%zu,14,%zu\n",    sizeof(GoodOrder),    alignof(GoodOrder),    sizeof(GoodOrder) - 14);
    std::printf("PointAoS,%zu,%zu,12,%zu\n",     sizeof(PointAoS),     alignof(PointAoS),     sizeof(PointAoS) - 12);
    std::printf("SmallMix,%zu,%zu,4,%zu\n",      sizeof(SmallMix),     alignof(SmallMix),     sizeof(SmallMix) - 4);
    std::printf("CacheAligned,%zu,%zu,12,%zu\n", sizeof(CacheAligned), alignof(CacheAligned), sizeof(CacheAligned) - 12);
    std::printf("PackedBad,%zu,%zu,14,%zu\n",    sizeof(PackedBad),    alignof(PackedBad),    sizeof(PackedBad) - 14);

    std::printf("=== ALIGNMENT BENCH ===\n");
    std::printf("level,size_kb,offset_bytes,bw_gbs,rel_to_64B\n");
    bench_level("L1d",  16ULL * 1024ULL,          200000ULL);
    bench_level("L2",   256ULL * 1024ULL,         10000ULL);
    bench_level("DRAM", 64ULL * 1024ULL * 1024ULL, 10ULL);
    return 0;
}
