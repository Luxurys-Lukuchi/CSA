#include <climits>
#include <cstddef>
#include <cstdint>

__attribute__((noinline, optimize("no-if-conversion", "no-if-conversion2")))
int32_t lb_branchy(const int32_t* a, size_t n, int32_t x) {
    size_t lo = 0, hi = n;
    while (lo < hi) {
        size_t mid = lo + ((hi - lo) >> 1);
        if (a[mid] < x) lo = mid + 1;
        else            hi = mid;
    }
    return (lo < n) ? a[lo] : INT32_MAX;
}

__attribute__((noinline))
int32_t lb_branchless(const int32_t* a, size_t n, int32_t x) {
    const int32_t* base = a;
    size_t len = n;
    while (len > 1) {
        size_t half = len >> 1;
        base += (base[half - 1] < x) * half;
        len -= half;
    }
    size_t idx = static_cast<size_t>(base - a) + (*base < x);
    return (idx < n) ? a[idx] : INT32_MAX;
}

__attribute__((noinline))
int32_t lb_branchless_prefetch(const int32_t* a, size_t n, int32_t x) {
    const int32_t* base = a;
    size_t len = n;
    while (len > 2) {
        size_t half = len >> 1;
        size_t next_len = len - half;
        size_t next_half = next_len >> 1;
        __builtin_prefetch(&base[next_half - 1], 0, 0);
        __builtin_prefetch(&base[half + next_half - 1], 0, 0);
        base += (base[half - 1] < x) * half;
        len = next_len;
    }
    if (len == 2) {
        base += (*base < x);
    }
    size_t idx = static_cast<size_t>(base - a) + (*base < x);
    return (idx < n) ? a[idx] : INT32_MAX;
}

__attribute__((noinline))
int32_t lb_eytzinger(const int32_t* eytz, size_t n, int32_t x) {
    size_t k = 1;
    while (k <= n) {
        __builtin_prefetch(eytz + (k << 4), 0, 0);
        k = (k << 1) + (eytz[k] < x);
    }
    k >>= __builtin_ffsll(static_cast<long long>(~k));
    return (k == 0) ? INT32_MAX : eytz[k];
}
