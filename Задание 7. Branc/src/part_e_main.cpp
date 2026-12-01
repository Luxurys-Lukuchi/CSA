#include "bench_common.hpp"
#include <cstdlib>
#include <cstring>

struct Base {
    virtual int32_t apply(int32_t x) const = 0;
    virtual ~Base() = default;
};
struct OpA : Base { int32_t apply(int32_t x) const override { return x ^ 0x55; } };
struct OpB : Base { int32_t apply(int32_t x) const override { return x * 3 + 1; } };
struct OpFinal final : Base { int32_t apply(int32_t x) const final { return x ^ 0x55; } };
template <class D> struct CrtpBase {
    int32_t apply(int32_t x) const { return static_cast<const D*>(this)->apply_impl(x); }
};
struct CrtpA : CrtpBase<CrtpA> { int32_t apply_impl(int32_t x) const { return x ^ 0x55; } };

int64_t run_table(const uint8_t* ops, size_t n);
int64_t run_switch(const uint8_t* ops, size_t n);
int64_t run_direct_noinline(size_t n);
int64_t run_direct_inline(size_t n);
int64_t run_virtual_poly(const Base* const* objs, size_t n);
int64_t run_final_direct(const OpFinal* obj, size_t n);
int64_t run_crtp(const CrtpA& obj, size_t n);
int64_t hot_process_with_cold(const int32_t* a, size_t n);

template <class Fn>
static double bench_ns(Fn fn, size_t n, int inner_reps, int runs, int64_t& out) {
    for (int w = 0; w < 2; ++w) { int64_t s = fn(); do_not_optimize(s); }
    std::vector<double> t;
    t.reserve(runs);
    int64_t last = 0;
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        int64_t acc = 0;
        for (int k = 0; k < inner_reps; ++k) { last = fn(); acc += last; }
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        
        t.push_back(dt * 1e9 / (static_cast<double>(n) * inner_reps));
    }
    out = last;
    return median(t);
}

static void fill_ops(std::vector<uint8_t>& ops, const char* pat) {
    Rng rng(42);
    for (size_t i = 0; i < ops.size(); ++i) {
        if (std::strcmp(pat, "const") == 0)      ops[i] = 2;
        else if (std::strcmp(pat, "cycle") == 0) ops[i] = static_cast<uint8_t>(i & 7);
        else                                     ops[i] = static_cast<uint8_t>(rng.next_u32() & 7);
    }
}

int main(int argc, char** argv) {
    pin_to_core0();
    constexpr size_t N = 500000;

    if (argc >= 5 && std::strcmp(argv[1], "uprof") == 0) {
        // Usage: part_e.exe uprof <table|switch|direct> <const|cycle|random> <iters>
        const char* var = argv[2];
        const char* pat = argv[3];
        int iters = std::stoi(argv[4]);
        std::vector<uint8_t> ops(N);
        fill_ops(ops, pat);

        int64_t acc = 0;
        double t0 = now_sec();
        if (std::strcmp(var, "table") == 0)       for (int k = 0; k < iters; ++k) acc += run_table(ops.data(), N);
        else if (std::strcmp(var, "switch") == 0) for (int k = 0; k < iters; ++k) acc += run_switch(ops.data(), N);
        else                                      for (int k = 0; k < iters; ++k) acc += run_direct_noinline(N);
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        std::printf("var=%s pat=%s iters=%d sec=%.6f ns_per_call=%.4f sum=%lld\n",
                    var, pat, iters, dt, dt * 1e9 / (static_cast<double>(N) * iters), (long long)acc);
        return 0;
    }

    constexpr int runs = 9;
    std::printf("group,variant,pattern,ns_per_call\n");

    const char* pats[] = {"const", "cycle", "random"};
    std::vector<uint8_t> ops(N);
    for (const char* pat : pats) {
        fill_ops(ops, pat);
        int64_t c1, c2;
        double t_sw = bench_ns([&]() { return run_switch(ops.data(), N); }, N, 10, runs, c1);
        double t_tb = bench_ns([&]() { return run_table(ops.data(), N);  }, N, 10, runs, c2);
        if (c1 != c2) { std::fprintf(stderr, "dispatch mismatch\n"); return 1; }
        std::printf("dispatch,switch_8,%s,%.4f\n", pat, t_sw);
        std::printf("dispatch,fn_table_8,%s,%.4f\n", pat, t_tb);
    }

    int64_t cd1, cd2;
    double t_dn = bench_ns([&]() { return run_direct_noinline(N); }, N, 20, runs, cd1);
    double t_di = bench_ns([&]() { return run_direct_inline(N);   }, N, 40, runs, cd2);
    if (cd1 != cd2) { std::fprintf(stderr, "direct mismatch\n"); return 1; }
    std::printf("dispatch,direct_noinline,const,%.4f\n", t_dn);
    std::printf("dispatch,direct_inline,const,%.4f\n",   t_di);

    // Virtual vs final vs CRTP
    OpA oa;
    OpB ob;
    OpFinal of;
    CrtpA ca;
    std::vector<const Base*> poly_const(N, &oa);
    std::vector<const Base*> poly_rand(N);
    Rng rng(42);
    for (size_t i = 0; i < N; ++i) poly_rand[i] = (rng.next_u32() & 1) ? static_cast<const Base*>(&oa) : static_cast<const Base*>(&ob);

    int64_t cv1, cv2, cv3, cv4;
    double t_vc = bench_ns([&]() { return run_virtual_poly(poly_const.data(), N); }, N, 20, runs, cv1);
    double t_vr = bench_ns([&]() { return run_virtual_poly(poly_rand.data(), N);  }, N, 10, runs, cv2);
    double t_fn = bench_ns([&]() { return run_final_direct(&of, N); }, N, 40, runs, cv3);
    double t_cr = bench_ns([&]() { return run_crtp(ca, N);          }, N, 40, runs, cv4);
    if (cv1 != cv3 || cv1 != cv4) { std::fprintf(stderr, "oop mismatch\n"); return 1; }
    std::printf("oop,virtual_monomorphic,const,%.4f\n",  t_vc);
    std::printf("oop,virtual_polymorphic,random,%.4f\n", t_vr);
    std::printf("oop,final_devirt,const,%.4f\n",         t_fn);
    std::printf("oop,crtp_static,const,%.4f\n",          t_cr);

    // Hot loop with cold error handler
    std::vector<int32_t> arr(N, 10);
    int64_t ch;
    double t_hot = bench_ns([&]() { return hot_process_with_cold(arr.data(), N); }, N, 20, runs, ch);
    std::printf("layout,hot_with_cold,no_errors,%.4f\n", t_hot);

    return 0;
}
