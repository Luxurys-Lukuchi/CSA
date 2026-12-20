#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>

struct PointAoS { float x, y, z; };
struct PointsSoA { float *x, *y, *z; };

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

__attribute__((noinline))
float sum_x_aos(const PointAoS* p, size_t n) {
    float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    size_t i = 0;
    for (; i + 3 < n; i += 4) {
        s0 += p[i].x; s1 += p[i + 1].x; s2 += p[i + 2].x; s3 += p[i + 3].x;
    }
    float s = (s0 + s1) + (s2 + s3);
    for (; i < n; ++i) s += p[i].x;
    return s;
}

__attribute__((noinline))
float sum_x_soa(const PointsSoA* p, size_t n) {
    const float* __restrict x = p->x;
    float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    size_t i = 0;
    for (; i + 3 < n; i += 4) {
        s0 += x[i]; s1 += x[i + 1]; s2 += x[i + 2]; s3 += x[i + 3];
    }
    float s = (s0 + s1) + (s2 + s3);
    for (; i < n; ++i) s += x[i];
    return s;
}

__attribute__((noinline))
float sum_xyz_aos(const PointAoS* p, size_t n) {
    float sx = 0, sy = 0, sz = 0;
    for (size_t i = 0; i < n; ++i) {
        sx += p[i].x;
        sy += p[i].y;
        sz += p[i].z;
    }
    return sx + sy + sz;
}

__attribute__((noinline))
float sum_xyz_soa(const PointsSoA* p, size_t n) {
    const float* __restrict x = p->x;
    const float* __restrict y = p->y;
    const float* __restrict z = p->z;
    float sx = 0, sy = 0, sz = 0;
    for (size_t i = 0; i < n; ++i) {
        sx += x[i];
        sy += y[i];
        sz += z[i];
    }
    return sx + sy + sz;
}

template <typename Fn>
static double bench(Fn fn, float& out_val) {
    out_val = fn(); // warmup
    double best = 1e30;
    for (int r = 0; r < 7; ++r) {
        double t0 = now_sec();
        float v = fn();
        double dt = now_sec() - t0;
        asm volatile("" : : "x"(v) : "memory");
        out_val = v;
        if (dt < best) best = dt;
    }
    return best;
}

int main() {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);
    constexpr size_t N = 10000000ULL;

    PointAoS* aos = static_cast<PointAoS*>(_aligned_malloc(N * sizeof(PointAoS), 64));
    PointsSoA soa;
    soa.x = static_cast<float*>(_aligned_malloc(N * sizeof(float), 64));
    soa.y = static_cast<float*>(_aligned_malloc(N * sizeof(float), 64));
    soa.z = static_cast<float*>(_aligned_malloc(N * sizeof(float), 64));
    if (!aos || !soa.x || !soa.y || !soa.z) return 1;

    for (size_t i = 0; i < N; ++i) {
        float vx = static_cast<float>(i % 97) * 0.01f;
        float vy = static_cast<float>((i * 3) % 89) * 0.01f;
        float vz = static_cast<float>((i * 7) % 83) * 0.01f;
        aos[i] = {vx, vy, vz};
        soa.x[i] = vx; soa.y[i] = vy; soa.z[i] = vz;
    }

    float r1, r2, r3, r4;
    double t_x_aos   = bench([&] { return sum_x_aos(aos, N); }, r1);
    double t_x_soa   = bench([&] { return sum_x_soa(&soa, N); }, r2);
    double t_xyz_aos = bench([&] { return sum_xyz_aos(aos, N); }, r3);
    double t_xyz_soa = bench([&] { return sum_xyz_soa(&soa, N); }, r4);

    std::printf("case,layout,time_ms,bytes_read_mb,bytes_per_op,bw_gbs,checksum\n");
    std::printf("sum_x,AoS,%.3f,%.1f,12,%.2f,%.1f\n",   t_x_aos * 1e3,   N * 12.0 / 1e6, (N * 12.0 / 1e9) / t_x_aos,   r1);
    std::printf("sum_x,SoA,%.3f,%.1f,4,%.2f,%.1f\n",    t_x_soa * 1e3,   N * 4.0  / 1e6, (N * 4.0  / 1e9) / t_x_soa,   r2);
    std::printf("sum_xyz,AoS,%.3f,%.1f,4,%.2f,%.1f\n",  t_xyz_aos * 1e3, N * 12.0 / 1e6, (N * 12.0 / 1e9) / t_xyz_aos, r3);
    std::printf("sum_xyz,SoA,%.3f,%.1f,4,%.2f,%.1f\n",  t_xyz_soa * 1e3, N * 12.0 / 1e6, (N * 12.0 / 1e9) / t_xyz_soa, r4);

    _aligned_free(aos); _aligned_free(soa.x); _aligned_free(soa.y); _aligned_free(soa.z);
    return 0;
}
