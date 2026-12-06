#include <limits.h>
#include <stdio.h>

__attribute__((noinline))
int f(int x) {
    return x + 1 > x;
}

int main(void) {
    volatile int v = INT_MAX;
    printf("f(INT_MAX) = %d\n", f(v));
    return 0;
}
