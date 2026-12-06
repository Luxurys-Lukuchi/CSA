#include <stddef.h>
#include <stdio.h>

__attribute__((noinline))
size_t h(size_t x) {
    return x << 64;
}

int main(void) {
    volatile size_t v = 1;
    printf("h(1) = %zu\n", h(v));
    return 0;
}
