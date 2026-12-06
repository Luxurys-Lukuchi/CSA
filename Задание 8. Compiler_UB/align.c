#include <stdint.h>
#include <stdio.h>

__attribute__((noinline))
int read_aligned(const void *p) {
    const int *ap = (const int *)__builtin_assume_aligned(p, 32);
    return *ap;
}

int main(void) {
    _Alignas(32) unsigned char buf[64];
    for (int i = 0; i < 64; ++i) buf[i] = (unsigned char)i;
    int v = read_aligned(buf + 1);
    printf("read_aligned(buf+1) = %d\n", v);
    return 0;
}
