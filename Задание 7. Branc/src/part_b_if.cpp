#include <cstdint>

__attribute__((noinline))
int32_t absdiff_if(int32_t x, int32_t y) {
    if (x < y) return y - x;
    return x - y;
}

__attribute__((noinline))
int32_t relu_if(int32_t x) {
    if (x < 0) return 0;
    return x;
}

__attribute__((noinline))
int32_t max_if(int32_t x, int32_t y) {
    if (x > y) return x;
    return y;
}
