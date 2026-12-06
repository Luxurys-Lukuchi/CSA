#include <stddef.h>
#include <stdio.h>

__attribute__((noinline))
void add_plain(int *dst, const int *a, const int *b, size_t n) {
    for (size_t i = 0; i < n; ++i) {
        dst[i] = a[i] + b[i];
    }
}

__attribute__((noinline))
void add_restrict(int *restrict dst, const int *restrict a, const int *restrict b, size_t n) {
    for (size_t i = 0; i < n; ++i) {
        dst[i] = a[i] + b[i];
    }
}

int main(void) {
    int a[64], b[64], c[64];
    for (int i = 0; i < 64; ++i) { a[i] = i; b[i] = i * 2; }
    add_plain(c, a, b, 64);
    add_restrict(c, a, b, 64);
    printf("c[63]=%d\n", c[63]);
    return 0;
}
