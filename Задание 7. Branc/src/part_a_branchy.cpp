#include <cstddef>
#include <cstdint>

int64_t sum_branchy(const int32_t* a, size_t n, int32_t p) {
    int64_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        if (a[i] < p) {
            s += a[i];
        }
    }
    return s;
}
