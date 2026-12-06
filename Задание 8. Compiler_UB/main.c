#include <stdio.h>

void buggy_lib_func(void);

int main(void) {
    buggy_lib_func();
    printf("main finished\n");
    return 0;
}
