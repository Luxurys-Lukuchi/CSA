#include "bench_common.hpp"
#include <cstdlib>
#include <cstring>

int32_t absdiff_if(int32_t x, int32_t y);
int32_t absdiff_ternary(int32_t x, int32_t y);
int32_t absdiff_mask(int32_t x, int32_t y);

int32_t relu_if(int32_t x);
int32_t relu_ternary(int32_t x);
int32_t relu_mask(int32_t x);

int32_t max_if(int32_t x, int32_t y);
int32_t max_ternary(int32_t x, int32_t y);
int32_t max_mask(int32_t x, int32_t y);

constexpr size_t N = 1u << 16; // 65536
static int32_t X[N], Y[N];

using BinFn = int32_t (*)(int32_t, int32_t);
using UnFn  = int32_t (*)(int32_t);

static void fill_binary(const char* pattern, bool gt_const) {
    Rng rng(42);
    for (size_t i = 0; i < N; ++i) {
        if (std::strcmp(pattern, "random") == 0) {
            X[i] = static_cast<int32_t>(rng.next_u32() % 1000);
            Y[i] = static_cast<int32_t>(rng.next_u32() % 1000);
        } else if (std::strcmp(pattern, "const") == 0) {
            int32_t base = static_cast<int32_t>(i % 1000);
            X[i] = gt_const ? (base + 1) : base;
            Y[i] = gt_const ? base : (base + 1);
        } else { // alt
            int32_t base = static_cast<int32_t>(i % 1000);
            X[i] = base;
            Y[i] = base + ((i & 1) ? 1 : -1);
        }
    }
}

static void fill_unary(const char* pattern) {
    Rng rng(42);
    for (size_t i = 0; i < N; ++i) {
        if (std::strcmp(pattern, "random") == 0) {
            X[i] = static_cast<int32_t>(rng.next_u32() % 1000) - 500;
        } else if (std::strcmp(pattern, "const") == 0) {
            X[i] = static_cast<int32_t>(i % 500) + 1; // always >= 0
        } else { // alt
            int32_t mag = static_cast<int32_t>(i % 500) + 1;
            X[i] = (i & 1) ? mag : -mag;
        }
    }
}

template <BinFn Fn>
static int64_t run_bin_once() {
    int64_t s = 0;
    for (size_t i = 0; i < N; ++i) s += Fn(X[i], Y[i]);
    return s;
}

template <UnFn Fn>
static int64_t run_un_once() {
    int64_t s = 0;
    for (size_t i = 0; i < N; ++i) s += Fn(X[i]);
    return s;
}

template <class Runner>
static double bench_call_ns(Runner runner, int inner_reps, int runs, int64_t& check_out) {
    for (int w = 0; w < 2; ++w) {
        int64_t s = runner();
        do_not_optimize(s);
    }
    std::vector<double> times;
    times.reserve(runs);
    int64_t last = 0;
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        int64_t acc = 0;
        for (int k = 0; k < inner_reps; ++k) acc += runner();
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        last = acc;
        times.push_back(dt * 1e9 / (static_cast<double>(N) * inner_reps));
    }
    check_out = last;
    return median(times);
}

int main(int argc, char** argv) {
    pin_to_core0();

    if (argc >= 2 && std::strcmp(argv[1], "uprof") == 0) {
        // Usage: part_b.exe uprof <absdiff|relu|max> <if|ternary|mask> <random|const|alt> <iters>
        if (argc < 6) return 1;
        const char* fn_name = argv[2];
        const char* var = argv[3];
        const char* pat = argv[4];
        int iters = std::stoi(argv[5]);

        int64_t acc = 0;
        double t0 = 0;
        if (std::strcmp(fn_name, "absdiff") == 0) {
            fill_binary(pat, false);
            t0 = now_sec();
            if (std::strcmp(var, "if") == 0)      for (int i = 0; i < iters; ++i) acc += run_bin_once<absdiff_if>();
            else if (std::strcmp(var, "ternary") == 0) for (int i = 0; i < iters; ++i) acc += run_bin_once<absdiff_ternary>();
            else                                  for (int i = 0; i < iters; ++i) acc += run_bin_once<absdiff_mask>();
        } else if (std::strcmp(fn_name, "relu") == 0) {
            fill_unary(pat);
            t0 = now_sec();
            if (std::strcmp(var, "if") == 0)      for (int i = 0; i < iters; ++i) acc += run_un_once<relu_if>();
            else if (std::strcmp(var, "ternary") == 0) for (int i = 0; i < iters; ++i) acc += run_un_once<relu_ternary>();
            else                                  for (int i = 0; i < iters; ++i) acc += run_un_once<relu_mask>();
        } else {
            fill_binary(pat, true);
            t0 = now_sec();
            if (std::strcmp(var, "if") == 0)      for (int i = 0; i < iters; ++i) acc += run_bin_once<max_if>();
            else if (std::strcmp(var, "ternary") == 0) for (int i = 0; i < iters; ++i) acc += run_bin_once<max_ternary>();
            else                                  for (int i = 0; i < iters; ++i) acc += run_bin_once<max_mask>();
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        std::printf("%s,%s,%s,iters=%d,sec=%.6f,ns_per_call=%.4f,sum=%lld\n",
                    fn_name, var, pat, iters, dt, dt * 1e9 / (static_cast<double>(N) * iters), (long long)acc);
        return 0;
    }

    const int inner_reps = 30;
    const int runs = 9;
    const char* patterns[] = {"random", "const", "alt"};

    std::printf("func,variant,pattern,ns_per_call\n");
    for (const char* pat : patterns) {
        int64_t c0, c1, c2;

        fill_binary(pat, false);
        double t0 = bench_call_ns(run_bin_once<absdiff_if>,      inner_reps, runs, c0);
        double t1 = bench_call_ns(run_bin_once<absdiff_ternary>, inner_reps, runs, c1);
        double t2 = bench_call_ns(run_bin_once<absdiff_mask>,    inner_reps, runs, c2);
        if (c0 != c1 || c0 != c2) { std::fprintf(stderr, "absdiff mismatch\n"); return 1; }
        std::printf("absdiff,if,%s,%.4f\n",      pat, t0);
        std::printf("absdiff,ternary,%s,%.4f\n", pat, t1);
        std::printf("absdiff,mask,%s,%.4f\n",    pat, t2);

        fill_unary(pat);
        t0 = bench_call_ns(run_un_once<relu_if>,      inner_reps, runs, c0);
        t1 = bench_call_ns(run_un_once<relu_ternary>, inner_reps, runs, c1);
        t2 = bench_call_ns(run_un_once<relu_mask>,    inner_reps, runs, c2);
        if (c0 != c1 || c0 != c2) { std::fprintf(stderr, "relu mismatch\n"); return 1; }
        std::printf("relu,if,%s,%.4f\n",      pat, t0);
        std::printf("relu,ternary,%s,%.4f\n", pat, t1);
        std::printf("relu,mask,%s,%.4f\n",    pat, t2);

        fill_binary(pat, true);
        t0 = bench_call_ns(run_bin_once<max_if>,      inner_reps, runs, c0);
        t1 = bench_call_ns(run_bin_once<max_ternary>, inner_reps, runs, c1);
        t2 = bench_call_ns(run_bin_once<max_mask>,    inner_reps, runs, c2);
        if (c0 != c1 || c0 != c2) { std::fprintf(stderr, "max mismatch\n"); return 1; }
        std::printf("max,if,%s,%.4f\n",      pat, t0);
        std::printf("max,ternary,%s,%.4f\n", pat, t1);
        std::printf("max,mask,%s,%.4f\n",    pat, t2);
    }
    return 0;
}
