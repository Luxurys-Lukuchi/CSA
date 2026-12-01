#include "bench_common.hpp"
#include <cstdlib>

struct Order {
    int32_t side;
    int32_t price;
    int32_t qty;
    int32_t fee;
};

void init_lower_table();
int64_t count_lower_cmp(const unsigned char* s, size_t n);
int64_t count_lower_tbl(const unsigned char* s, size_t n);

int64_t process_orders_branchy(const Order* orders, size_t n);
void partition_orders(const Order* orders, size_t n, Order* buy, size_t& nb, Order* sell, size_t& ns);
int64_t process_orders_split_work(const Order* buy, size_t nb, const Order* sell, size_t ns);

int64_t flags_inc_if(const int32_t* vals, const uint8_t* flg, size_t n);
int64_t flags_inc_arith(const int32_t* vals, const uint8_t* flg, size_t n);
int64_t flags_clear_if(const int32_t* vals, const uint8_t* flg, size_t n);
int64_t flags_clear_mul(const int32_t* vals, const uint8_t* flg, size_t n);
int64_t flags_clear_cmov(const int32_t* vals, const uint8_t* flg, size_t n);

template <class Fn>
static double bench_ns(Fn fn, size_t n, int inner_reps, int runs, int64_t& check_out) {
    for (int w = 0; w < 2; ++w) { int64_t r = fn(); do_not_optimize(r); }
    std::vector<double> t;
    t.reserve(runs);
    int64_t last = 0;
    for (int r = 0; r < runs; ++r) {
        double t0 = now_sec();
        int64_t acc = 0;
        for (int k = 0; k < inner_reps; ++k) acc += fn();
        double dt = now_sec() - t0;
        do_not_optimize(acc);
        last = acc;
        t.push_back(dt * 1e9 / (static_cast<double>(n) * inner_reps));
    }
    check_out = last;
    return median(t);
}

int main() {
    pin_to_core0();
    init_lower_table();
    constexpr size_t N = 1000000;
    constexpr int runs = 9;
    Rng rng(42);

    std::printf("experiment,variant,ns_per_elem\n");

    // 1. ASCII table vs comparisons
    std::vector<unsigned char> chars(N);
    for (size_t i = 0; i < N; ++i) chars[i] = static_cast<unsigned char>(rng.next_u32() & 0x7F);
    int64_t c1, c2;
    double t_cmp = bench_ns([&]() { return count_lower_cmp(chars.data(), N); }, N, 10, runs, c1);
    double t_tbl = bench_ns([&]() { return count_lower_tbl(chars.data(), N); }, N, 10, runs, c2);
    if (c1 != c2) { std::fprintf(stderr, "ascii mismatch\n"); return 1; }
    std::printf("ascii_islower,comparisons,%.4f\n", t_cmp);
    std::printf("ascii_islower,table_256B,%.4f\n",  t_tbl);

    // 2. Data partitioning (buy / sell)
    std::vector<Order> orders(N), buy(N), sell(N);
    for (size_t i = 0; i < N; ++i) {
        orders[i] = { static_cast<int32_t>(rng.next_u32() & 1),
                      static_cast<int32_t>(rng.next_u32() % 1000),
                      static_cast<int32_t>(rng.next_u32() % 100),
                      static_cast<int32_t>(rng.next_u32() % 20) };
    }
    size_t nb = 0, ns = 0;
    double t_ord_br = bench_ns([&]() { return process_orders_branchy(orders.data(), N); }, N, 5, runs, c1);
    double t_ord_total = bench_ns([&]() {
        partition_orders(orders.data(), N, buy.data(), nb, sell.data(), ns);
        return process_orders_split_work(buy.data(), nb, sell.data(), ns);
    }, N, 5, runs, c2);
    if (c1 != c2) { std::fprintf(stderr, "orders mismatch\n"); return 1; }
    // Also measure split work alone (after data is already partitioned)
    partition_orders(orders.data(), N, buy.data(), nb, sell.data(), ns);
    double t_ord_work_only = bench_ns([&]() {
        return process_orders_split_work(buy.data(), nb, sell.data(), ns);
    }, N, 5, runs, c2);
    std::printf("partition_orders,branchy_single_pass,%.4f\n", t_ord_br);
    std::printf("partition_orders,split_total_with_part,%.4f\n", t_ord_total);
    std::printf("partition_orders,split_work_only,%.4f\n", t_ord_work_only);

    // 3. Boolean flags 0/1
    std::vector<int32_t> vals(N);
    std::vector<uint8_t> flg(N);
    for (size_t i = 0; i < N; ++i) {
        vals[i] = static_cast<int32_t>(rng.next_u32() % 1000);
        flg[i]  = static_cast<uint8_t>(rng.next_u32() & 1);
    }
    int64_t c3;
    double t_inc_if = bench_ns([&]() { return flags_inc_if(vals.data(), flg.data(), N); }, N, 5, runs, c1);
    double t_inc_ar = bench_ns([&]() { return flags_inc_arith(vals.data(), flg.data(), N); }, N, 5, runs, c2);
    if (c1 != c2) { std::fprintf(stderr, "inc mismatch\n"); return 1; }
    std::printf("flags_inc,if_branchy,%.4f\n", t_inc_if);
    std::printf("flags_inc,arith_01,%.4f\n",   t_inc_ar);

    double t_clr_if  = bench_ns([&]() { return flags_clear_if(vals.data(), flg.data(), N); }, N, 5, runs, c1);
    double t_clr_mul = bench_ns([&]() { return flags_clear_mul(vals.data(), flg.data(), N); }, N, 5, runs, c2);
    double t_clr_cmv = bench_ns([&]() { return flags_clear_cmov(vals.data(), flg.data(), N); }, N, 5, runs, c3);
    if (c1 != c2 || c1 != c3) { std::fprintf(stderr, "clear mismatch\n"); return 1; }
    std::printf("flags_clear,if_branchy,%.4f\n", t_clr_if);
    std::printf("flags_clear,mul_not_flag,%.4f\n", t_clr_mul);
    std::printf("flags_clear,ternary_cmov,%.4f\n", t_clr_cmv);

    return 0;
}
