#include <stdio.h>

__attribute__((noinline))
int *identity(int *p) {
    return p;
}

__attribute__((noinline))
int *bad_func(void) {
    int local = 42;
    return identity(&local);
}

int main(void) {
    int *p = bad_func();
    printf("%d\n", *p);
    return 0;
}
