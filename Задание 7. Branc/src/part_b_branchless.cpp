#include <cstdint>

__attribute__((noinline))
int32_t absdiff_ternary(int32_t x, int32_t y) {
    return (x < y) ? (y - x) : (x - y);
}

__attribute__((noinline))
int32_t absdiff_mask(int32_t x, int32_t y) {
    int32_t d = x - y;
    int32_t m = d >> 31;
    return (d ^ m) - m;
}

__attribute__((noinline))
int32_t relu_ternary(int32_t x) {
    return (x < 0) ? 0 : x;
}

__attribute__((noinline))
int32_t relu_mask(int32_t x) {
    uint32_t m = static_cast<uint32_t>(static_cast<int32_t>(x < 0) - 1);
    return static_cast<int32_t>(static_cast<uint32_t>(x) & m);
}

__attribute__((noinline))
int32_t max_ternary(int32_t x, int32_t y) {
    return (x > y) ? x : y;
}

__attribute__((noinline))
int32_t max_mask(int32_t x, int32_t y) {
    int32_t d = x - y;
    int32_t m = d >> 31;
    return x - (d & m);
}
