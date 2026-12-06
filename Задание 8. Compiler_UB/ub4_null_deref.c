#include <stdio.h>

__attribute__((noinline))
int check_after_deref(int *p) {
    int val = *p;
    if (p == NULL) {
        return -1;
    }
    return val;
}

int main(void) {
    int *volatile p = NULL;
    printf("check_after_deref(NULL) = %d\n", check_after_deref(p));
    return 0;
}
