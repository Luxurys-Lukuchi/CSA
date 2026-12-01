#include <cstddef>
#include <cstdint>

static unsigned char lower_table[256];

void init_lower_table() {
    for (int c = 0; c < 256; ++c) {
        lower_table[c] = static_cast<unsigned char>(c >= 'a' && c <= 'z');
    }
}

__attribute__((noinline))
int islower_cmp(unsigned char c) {
    return (c >= 'a' && c <= 'z');
}

__attribute__((noinline))
int islower_tbl(unsigned char c) {
    return lower_table[c];
}

int64_t count_lower_cmp(const unsigned char* s, size_t n) {
    int64_t cnt = 0;
    for (size_t i = 0; i < n; ++i) {
        cnt += (s[i] >= 'a' && s[i] <= 'z');
    }
    return cnt;
}

int64_t count_lower_tbl(const unsigned char* s, size_t n) {
    int64_t cnt = 0;
    for (size_t i = 0; i < n; ++i) {
        cnt += lower_table[s[i]];
    }
    return cnt;
}

// --- 2. Data partitioning (buy / sell) ---
struct Order {
    int32_t side; // 0 = BUY, 1 = SELL
    int32_t price;
    int32_t qty;
    int32_t fee;
};

static inline int64_t work_buy(const Order& o) {
    return static_cast<int64_t>(o.price) * o.qty + o.fee;
}

static inline int64_t work_sell(const Order& o) {
    return static_cast<int64_t>(o.price) * o.qty - o.fee * 2 + 7;
}

__attribute__((noinline, optimize("no-if-conversion", "no-if-conversion2")))
int64_t process_orders_branchy(const Order* orders, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        if (orders[i].side == 0) {
            acc += work_buy(orders[i]);
        } else {
            acc -= work_sell(orders[i]);
        }
    }
    return acc;
}

__attribute__((noinline))
void partition_orders(const Order* orders, size_t n, Order* buy, size_t& nb, Order* sell, size_t& ns) {
    nb = 0;
    ns = 0;
    for (size_t i = 0; i < n; ++i) {
        if (orders[i].side == 0) buy[nb++] = orders[i];
        else                     sell[ns++] = orders[i];
    }
}

__attribute__((noinline))
int64_t process_orders_split_work(const Order* buy, size_t nb, const Order* sell, size_t ns) {
    int64_t acc = 0;
    for (size_t i = 0; i < nb; ++i) acc += work_buy(buy[i]);
    for (size_t i = 0; i < ns; ++i) acc -= work_sell(sell[i]);
    return acc;
}

// --- 3. Boolean flags 0/1 ---
__attribute__((noinline, optimize("no-if-conversion", "no-if-conversion2")))
int64_t flags_inc_if(const int32_t* vals, const uint8_t* flg, size_t n) {
    int64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = vals[i];
        if (flg[i]) x += 1;
        sum += x;
    }
    return sum;
}

__attribute__((noinline))
int64_t flags_inc_arith(const int32_t* vals, const uint8_t* flg, size_t n) {
    int64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = vals[i];
        x += flg[i];
        sum += x;
    }
    return sum;
}

__attribute__((noinline, optimize("no-if-conversion", "no-if-conversion2")))
int64_t flags_clear_if(const int32_t* vals, const uint8_t* flg, size_t n) {
    int64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = vals[i];
        if (flg[i]) x = 0;
        sum += x;
    }
    return sum;
}

__attribute__((noinline))
int64_t flags_clear_mul(const int32_t* vals, const uint8_t* flg, size_t n) {
    int64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = vals[i];
        x *= !flg[i];
        sum += x;
    }
    return sum;
}

__attribute__((noinline))
int64_t flags_clear_cmov(const int32_t* vals, const uint8_t* flg, size_t n) {
    int64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = vals[i];
        x = flg[i] ? 0 : x;
        sum += x;
    }
    return sum;
}
