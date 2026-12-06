#include <stdio.h>

__attribute__((noinline))
int g(int x) {
    return x << 8;
}

int main(void) {
    volatile int v = -1;
    printf("g(-1) = %d\n", g(v));
    return 0;
}
