#include "bench_common.hpp"
#include <cstdlib>
#include <cstring>

int32_t lb_branchy(const int32_t* a, size_t n, int32_t x);
int32_t lb_branchless(const int32_t* a, size_t n, int32_t x);
int32_t lb_branchless_prefetch(const int32_t* a, size_t n, int32_t x);
int32_t lb_eytzinger(const int32_t* eytz, size_t n, int32_t x);

static void build_eytzinger(const int32_t* sorted, int32_t* eytz, size_t n, size_t k, size_t& i) {
    if (k <= n) {
        build_eytzinger(sorted, eytz, n, k << 1, i);
        eytz[k] = sorted[i++];
        build_eytzinger(sorted, eytz, n, (k << 1) + 1, i);
    }
}

using SearchFn = int32_t (*)(const int32_t*, size_t, int32_t);

static double bench_queries(SearchFn fn, const int32_t* arr, size_t n,
                            const std::vector<int32_t>& queries, int runs, int64_t& check_out) {
    // Warmup
    int64_t w = 0;
    size_t wn = std::min<size_t>(queries.size(), 50000);
    for (size_t i = 0; i < wn; ++i) w += fn(arr, n, queries[i]);
    do_not_optimize(w);

    std::vector<double> t;
    t.reserve(runs);
    int64_t last = 0;
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        int64_t acc = 0;
        for (int32_t q : queries) {
            acc += fn(arr, n, q);
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        last = acc;
        t.push_back(dt * 1e9 / static_cast<double>(queries.size()));
    }
    check_out = last;
    return median(t);
}

static void prepare_data(size_t n, size_t qcount, std::vector<int32_t>& arr,
                         std::vector<int32_t>& eytz, std::vector<int32_t>& queries) {
    arr.resize(n);
    for (size_t i = 0; i < n; ++i) {
        arr[i] = static_cast<int32_t>(i * 2);
    }
    eytz.assign(n + 1, 0);
    size_t idx = 0;
    build_eytzinger(arr.data(), eytz.data(), n, 1, idx);

    Rng rng(12345);
    queries.resize(qcount);
    uint64_t max_val = static_cast<uint64_t>(n) * 2 + 2;
    for (size_t i = 0; i < qcount; ++i) {
        queries[i] = static_cast<int32_t>(rng.next_u64() % max_val);
    }
}

int main(int argc, char** argv) {
    pin_to_core0();

    if (argc >= 5 && std::strcmp(argv[1], "uprof") == 0) {
        // Usage: part_d.exe uprof <branchy|branchless|prefetch|eytzinger> <exp> <iters>
        const char* var = argv[2];
        int exp = std::stoi(argv[3]);
        int iters = std::stoi(argv[4]);
        size_t n = 1ULL << exp;
        constexpr size_t Q = 1000000;

        std::vector<int32_t> arr, eytz, queries;
        prepare_data(n, Q, arr, eytz, queries);

        SearchFn fn = lb_branchy;
        const int32_t* ptr = arr.data();
        if (std::strcmp(var, "branchless") == 0) fn = lb_branchless;
        else if (std::strcmp(var, "prefetch") == 0) fn = lb_branchless_prefetch;
        else if (std::strcmp(var, "eytzinger") == 0) { fn = lb_eytzinger; ptr = eytz.data(); }

        // Warmup
        int64_t w = 0;
        for (size_t i = 0; i < 50000; ++i) w += fn(ptr, n, queries[i]);
        do_not_optimize(w);

        double t0 = now_sec();
        int64_t acc = 0;
        for (int it = 0; it < iters; ++it) {
            for (int32_t q : queries) acc += fn(ptr, n, q);
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        std::printf("var=%s exp=%d N=%zu iters=%d sec=%.6f ns_per_q=%.4f sum=%lld\n",
                    var, exp, n, iters, dt, dt * 1e9 / (static_cast<double>(Q) * iters), (long long)acc);
        return 0;
    }

    constexpr size_t Q = 1000000;
    constexpr int runs = 5;
    std::printf("exp,N,bytes,branchy_ns,branchless_ns,prefetch_ns,eytzinger_ns\n");

    for (int exp = 10; exp <= 24; ++exp) {
        size_t n = 1ULL << exp;
        std::vector<int32_t> arr, eytz, queries;
        prepare_data(n, Q, arr, eytz, queries);

        int64_t c0, c1, c2, c3;
        double t0 = bench_queries(lb_branchy,             arr.data(),  n, queries, runs, c0);
        double t1 = bench_queries(lb_branchless,          arr.data(),  n, queries, runs, c1);
        double t2 = bench_queries(lb_branchless_prefetch, arr.data(),  n, queries, runs, c2);
        double t3 = bench_queries(lb_eytzinger,           eytz.data(), n, queries, runs, c3);

        if (c0 != c1 || c0 != c2 || c0 != c3) {
            std::fprintf(stderr, "MISMATCH at exp=%d: %lld %lld %lld %lld\n",
                         exp, (long long)c0, (long long)c1, (long long)c2, (long long)c3);
            return 1;
        }
        std::printf("%d,%zu,%zu,%.4f,%.4f,%.4f,%.4f\n",
                    exp, n, n * sizeof(int32_t), t0, t1, t2, t3);
        std::fflush(stdout);
    }
    return 0;
}
