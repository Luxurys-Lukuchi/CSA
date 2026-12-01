#include "bench_common.hpp"
#include <cstdlib>
#include <cstring>

int64_t sum_branchy(const int32_t* a, size_t n, int32_t p);
int64_t sum_cmov(const int32_t* a, size_t n, int32_t p);
int64_t sum_arith(const int32_t* a, size_t n, int32_t p);
int64_t sum_all(const int32_t* a, size_t n);

static int64_t sum_all_wrap(const int32_t* a, size_t n, int32_t) {
    return sum_all(a, n);
}

using SumFn = int64_t (*)(const int32_t*, size_t, int32_t);

static double bench_ns(SumFn fn, const int32_t* a, size_t n, int32_t p, int inner_reps, int runs) {
    for (int w = 0; w < 2; ++w) {
        int64_t s = fn(a, n, p);
        do_not_optimize(s);
    }
    std::vector<double> times;
    times.reserve(runs);
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        int64_t acc = 0;
        for (int k = 0; k < inner_reps; ++k) {
            acc += fn(a, n, p);
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        times.push_back(dt * 1e9 / (static_cast<double>(n) * inner_reps));
    }
    return median(times);
}

static void run_sweep(size_t n, int inner_reps, int runs, FILE* out) {
    Rng rng(42);
    std::vector<int32_t> rnd(n);
    for (size_t i = 0; i < n; ++i) {
        rnd[i] = static_cast<int32_t>(rng.next_u32() % 100);
    }
    std::vector<int32_t> srt = rnd;
    std::sort(srt.begin(), srt.end());

    // Verify all versions return the exact same sum at P=50
    int64_t c0 = sum_branchy(rnd.data(), n, 50);
    int64_t c1 = sum_cmov(rnd.data(), n, 50);
    int64_t c2 = sum_arith(rnd.data(), n, 50);
    int64_t c3 = sum_branchy(srt.data(), n, 50);
    if (c0 != c1 || c0 != c2 || c0 != c3) {
        std::fprintf(stderr, "CHECKSUM MISMATCH: %lld %lld %lld %lld\n",
                     (long long)c0, (long long)c1, (long long)c2, (long long)c3);
        std::exit(1);
    }

    std::fprintf(out, "N,order,P,branchy_ns,cmov_ns,arith_ns,all_ns\n");
    const std::pair<const char*, const std::vector<int32_t>*> datasets[] = {
        {"random", &rnd},
        {"sorted", &srt}
    };

    for (auto [name, vec] : datasets) {
        for (int p = 0; p <= 100; p += 5) {
            double t_br = bench_ns(sum_branchy, vec->data(), n, p, inner_reps, runs);
            double t_cm = bench_ns(sum_cmov, vec->data(), n, p, inner_reps, runs);
            double t_ar = bench_ns(sum_arith, vec->data(), n, p, inner_reps, runs);
            double t_al = bench_ns(sum_all_wrap, vec->data(), n, p, inner_reps, runs);
            std::fprintf(out, "%zu,%s,%d,%.4f,%.4f,%.4f,%.4f\n",
                         n, name, p, t_br, t_cm, t_ar, t_al);
            std::fflush(out);
        }
    }
}

int main(int argc, char** argv) {
    pin_to_core0();

    if (argc >= 2 && std::strcmp(argv[1], "sweep") == 0) {
        size_t n = (argc >= 3) ? std::stoull(argv[2]) : 1000000ULL;
        int inner_reps = (argc >= 4) ? std::stoi(argv[3]) : 5;
        int runs = (argc >= 5) ? std::stoi(argv[4]) : 9;
        run_sweep(n, inner_reps, runs, stdout);
        return 0;
    }

    if (argc >= 6 && std::strcmp(argv[1], "uprof") == 0) {
        // Usage: part_a.exe uprof <branchy|cmov|arith|all> <P> <0=random|1=sorted> <iters> [N]
        const char* variant = argv[2];
        int32_t p = std::stoi(argv[3]);
        int sorted = std::stoi(argv[4]);
        int iters = std::stoi(argv[5]);
        size_t n = (argc >= 7) ? std::stoull(argv[6]) : 1000000ULL;

        Rng rng(42);
        std::vector<int32_t> data(n);
        for (size_t i = 0; i < n; ++i) {
            data[i] = static_cast<int32_t>(rng.next_u32() % 100);
        }
        if (sorted) {
            std::sort(data.begin(), data.end());
        }

        SumFn fn = sum_branchy;
        if (std::strcmp(variant, "cmov") == 0) fn = sum_cmov;
        else if (std::strcmp(variant, "arith") == 0) fn = sum_arith;
        else if (std::strcmp(variant, "all") == 0) fn = sum_all_wrap;

        // Warmup
        int64_t w = fn(data.data(), n, p);
        do_not_optimize(w);

        double t0 = now_sec();
        int64_t acc = 0;
        for (int it = 0; it < iters; ++it) {
            acc += fn(data.data(), n, p);
        }
        double dt = now_sec() - t0;
        do_not_optimize(acc);

        std::printf("variant=%s order=%s N=%zu P=%d iters=%d total_sec=%.6f ns_per_elem=%.4f checksum=%lld\n",
                    variant, sorted ? "sorted" : "random", n, p, iters,
                    dt, dt * 1e9 / (static_cast<double>(n) * iters), (long long)acc);
        return 0;
    }

    std::fprintf(stderr, "Usage:\n  part_a.exe sweep [N] [inner_reps] [runs]\n  part_a.exe uprof <branchy|cmov|arith|all> <P> <0|1> <iters> [N]\n");
    return 1;
}
