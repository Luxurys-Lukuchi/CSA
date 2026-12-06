#include <stdio.h>
#include <stdlib.h>

__attribute__((noinline))
void make_leak(void) {
    char *p = (char *)malloc(10);
    if (!p) return;
    p[0] = 7;
    printf("allocated %p: %d\n", (void *)p, p[0]);
}

int main(void) {
    make_leak();
    return 0;
}
