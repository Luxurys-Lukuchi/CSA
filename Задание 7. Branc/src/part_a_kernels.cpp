#include <cstddef>
#include <cstdint>

int64_t sum_cmov(const int32_t* a, size_t n, int32_t p) {
    int64_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        s += (a[i] < p) ? a[i] : 0;
    }
    return s;
}

int64_t sum_arith(const int32_t* a, size_t n, int32_t p) {
    int64_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        s += static_cast<int32_t>(a[i] < p) * a[i];
    }
    return s;
}

int64_t sum_all(const int32_t* a, size_t n) {
    int64_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        s += a[i];
    }
    return s;
}
