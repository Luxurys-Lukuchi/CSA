#include "bench_common.hpp"
#include <cstdlib>
#include <cstring>

__attribute__((noinline))
int64_t pgo_sum(const int32_t* a, size_t n, int32_t p) {
    int64_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        if (a[i] < p) {
            s += a[i];
        }
    }
    return s;
}

__attribute__((noinline))
int64_t pgo_switch(const uint8_t* ops, const int32_t* vals, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = vals[i];
        switch (ops[i]) {
            case 0: acc += x + 1; break;
            case 1: acc += x * 3; break;
            case 2: acc += x ^ 0x55; break;
            case 3: acc += x - 7; break;
            case 4: acc += (x << 1) + 5; break;
            case 5: acc += x ^ 0x33; break;
            case 6: acc += x + 13; break;
            default: acc += x * 5 - 3; break;
        }
    }
    return acc;
}

static void make_workload(const char* mode, size_t n,
                          std::vector<int32_t>& a, std::vector<uint8_t>& ops, int32_t& p_out) {
    Rng rng(42);
    a.resize(n);
    ops.resize(n);
    bool skewed = (std::strcmp(mode, "skewed") == 0);
    p_out = skewed ? 98 : 50;
    for (size_t i = 0; i < n; ++i) {
        a[i] = static_cast<int32_t>(rng.next_u32() % 100);
        if (skewed) {
            uint32_t r = rng.next_u32() % 100;
            ops[i] = (r < 95) ? 0 : static_cast<uint8_t>(1 + (r % 7));
        } else {
            ops[i] = static_cast<uint8_t>(rng.next_u32() & 7);
        }
    }
}

template <class Fn>
static double bench_ns(Fn fn, size_t n, int inner_reps, int runs) {
    for (int w = 0; w < 2; ++w) { int64_t s = fn(); do_not_optimize(s); }
    std::vector<double> t;
    t.reserve(runs);
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        int64_t acc = 0;
        for (int k = 0; k < inner_reps; ++k) {
            int64_t res = fn();
            do_not_optimize(res);
            acc += res;
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        t.push_back(dt * 1e9 / (static_cast<double>(n) * inner_reps));
    }
    return median(t);
}

int main(int argc, char** argv) {
    pin_to_core0();
    constexpr size_t N = 1000000;

    if (argc >= 3 && std::strcmp(argv[1], "train") == 0) {
        std::vector<int32_t> a;
        std::vector<uint8_t> ops;
        int32_t p = 50;
        make_workload(argv[2], N, a, ops, p);
        int64_t acc = 0;
        for (int k = 0; k < 40; ++k) {
            int64_t r1 = pgo_sum(a.data(), N, p);
            int64_t r2 = pgo_switch(ops.data(), a.data(), N);
            do_not_optimize(r1);
            do_not_optimize(r2);
            acc += r1 + r2;
        }
        do_not_optimize(acc);
        return 0;
    }

    if (argc >= 5 && std::strcmp(argv[1], "uprof") == 0) {
        const char* fn_name = argv[2];
        const char* mode = argv[3];
        int iters = std::stoi(argv[4]);
        std::vector<int32_t> a;
        std::vector<uint8_t> ops;
        int32_t p = 50;
        make_workload(mode, N, a, ops, p);
        int64_t acc = 0;
        double t0 = now_sec();
        for (int k = 0; k < iters; ++k) {
            int64_t res = (std::strcmp(fn_name, "sum") == 0)
                ? pgo_sum(a.data(), N, p)
                : pgo_switch(ops.data(), a.data(), N);
            do_not_optimize(res);
            acc += res;
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        std::printf("%s,%s,sec=%.4f,ns=%.4f,sum=%lld\n", fn_name, mode, dt,
                    dt * 1e9 / (static_cast<double>(N) * iters), (long long)acc);
        return 0;
    }

    const char* tag = (argc >= 2) ? argv[1] : "base";
    for (const char* mode : {"skewed", "random"}) {
        std::vector<int32_t> a;
        std::vector<uint8_t> ops;
        int32_t p = 50;
        make_workload(mode, N, a, ops, p);
        double t_sum = bench_ns([&]() { return pgo_sum(a.data(), N, p); }, N, 8, 9);
        double t_sw  = bench_ns([&]() { return pgo_switch(ops.data(), a.data(), N); }, N, 8, 9);
        std::printf("%s,%s,sum,%.4f\n",    tag, mode, t_sum);
        std::printf("%s,%s,switch,%.4f\n", tag, mode, t_sw);
    }
    return 0;
}
