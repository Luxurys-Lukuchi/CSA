#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <malloc.h>

#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

struct alignas(64) Node {
    uint32_t next;
    uint32_t pad[15];
};
static_assert(sizeof(Node) == 64, "Node must be 64 bytes");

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

template <int M>
__attribute__((noinline))
uint64_t chase_mlp(const Node* nodes, uint32_t* cur, size_t iters) {
    uint32_t idx[M];
    for (int c = 0; c < M; ++c) idx[c] = cur[c];

    for (size_t k = 0; k < iters; ++k) {
        #pragma GCC unroll 32
        for (int c = 0; c < M; ++c) {
            idx[c] = nodes[idx[c]].next;
        }
    }

    uint64_t sum = 0;
    for (int c = 0; c < M; ++c) {
        cur[c] = idx[c];
        sum += idx[c];
    }
    return sum;
}

template <int M>
static void run_m(const Node* nodes, size_t n_nodes, double base_lat_ns) {
    std::vector<uint32_t> cur(M);
    // Start M chains evenly spaced along the single giant Sattolo cycle
    uint32_t pos = 0;
    size_t step_gap = n_nodes / M;
    for (int c = 0; c < M; ++c) {
        cur[c] = pos;
        for (size_t s = 0; s < step_gap; ++s) pos = nodes[pos].next;
    }

    volatile uint64_t sink = 0;
    // Warmup
    sink ^= chase_mlp<M>(nodes, cur.data(), 50000ULL);

    constexpr size_t iters = 2000000ULL;
    double best = 1e30;
    for (int r = 0; r < 3; ++r) {
        double t0 = now_sec();
        uint64_t s = chase_mlp<M>(nodes, cur.data(), iters);
        double dt = now_sec() - t0;
        sink ^= s;
        if (dt < best) best = dt;
    }

    double total_accesses = static_cast<double>(iters) * M;
    double eff_ns = best * 1e9 / total_accesses;
    double mops = total_accesses / best / 1e6;
    double bw_gbs = (total_accesses * 64.0) / best / 1e9;
    double mlp = (base_lat_ns > 0.0) ? (base_lat_ns / eff_ns) : 1.0;

    std::printf("%d,%.3f,%.2f,%.2f,%.2f\n", M, eff_ns, mops, bw_gbs, mlp);
}

int main(int argc, char** argv) {
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);

    size_t mb = (argc > 1) ? std::stoull(argv[1]) : 256ULL;
    size_t bytes = mb * 1024ULL * 1024ULL;
    size_t n = bytes / sizeof(Node);

    Node* nodes = static_cast<Node*>(_aligned_malloc(bytes, 4096));
    if (!nodes) {
        std::fprintf(stderr, "alloc failed for %zu MB\n", mb);
        return 1;
    }

    // Build single random cyclic permutation (Sattolo) over 64-byte cache lines
    std::vector<uint32_t> perm(n);
    for (size_t i = 0; i < n; ++i) perm[i] = static_cast<uint32_t>(i);
    for (size_t i = n - 1; i > 0; --i) {
        size_t j = static_cast<size_t>(rng_next() % i);
        uint32_t t = perm[i]; perm[i] = perm[j]; perm[j] = t;
    }
    for (size_t i = 0; i < n; ++i) nodes[i].next = perm[i];
    perm.clear();
    perm.shrink_to_fit();

    // Measure M=1 first to get baseline latency L1 for MLP speedup ratio
    uint32_t cur1 = 0;
    volatile uint64_t sink = 0;
    sink ^= chase_mlp<1>(nodes, &cur1, 50000ULL);
    double best1 = 1e30;
    constexpr size_t iters1 = 2000000ULL;
    for (int r = 0; r < 3; ++r) {
        double t0 = now_sec();
        sink ^= chase_mlp<1>(nodes, &cur1, iters1);
        double dt = now_sec() - t0;
        if (dt < best1) best1 = dt;
    }
    double base_ns = best1 * 1e9 / static_cast<double>(iters1);

    std::printf("m,eff_ns,m_access_per_s,bw_gbs,mlp_speedup\n");
    std::printf("1,%.3f,%.2f,%.2f,1.00\n",
                base_ns,
                static_cast<double>(iters1) / best1 / 1e6,
                (static_cast<double>(iters1) * 64.0) / best1 / 1e9);

    run_m<2>(nodes, n, base_ns);
    run_m<4>(nodes, n, base_ns);
    run_m<6>(nodes, n, base_ns);
    run_m<8>(nodes, n, base_ns);
    run_m<10>(nodes, n, base_ns);
    run_m<12>(nodes, n, base_ns);
    run_m<16>(nodes, n, base_ns);
    run_m<20>(nodes, n, base_ns);
    run_m<24>(nodes, n, base_ns);
    run_m<32>(nodes, n, base_ns);

    _aligned_free(nodes);
    return 0;
}
