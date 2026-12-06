#include <stdio.h>

__attribute__((noinline))
int foo(int *x, short *y) {
    *x = 5;
    *y = 10;
    return *x;
}

int main(void) {
    int i = 0;
    int res = foo(&i, (short *)&i);
    printf("foo(&i, (short *)&i) = %d (actual i = %d)\n", res, i);
    return 0;
}
