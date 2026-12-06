#include <stddef.h>
#include <stdio.h>

void scale_plain(int *dst, const int *src, size_t n) {
    for (size_t i = 0; i < n; ++i) {
        dst[i] = src[i] * 2;
    }
}

void scale_restrict(int *restrict dst, const int *restrict src, size_t n) {
    for (size_t i = 0; i < n; ++i) {
        dst[i] = src[i] * 2;
    }
}

static void print_arr(const char *tag, const int *a, size_t n) {
    printf("%s:", tag);
    for (size_t i = 0; i < n; ++i) printf(" %d", a[i]);
    printf("\n");
}

int main(void) {
    int a1[16], a2[16];
    for (int i = 0; i < 16; ++i) a1[i] = a2[i] = i + 1;

    scale_plain(a1 + 1, a1, 15);
    scale_restrict(a2 + 1, a2, 15);

    print_arr("plain   ", a1, 16);
    print_arr("restrict", a2, 16);
    return 0;
}
