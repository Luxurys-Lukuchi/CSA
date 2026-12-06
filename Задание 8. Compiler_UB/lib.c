#include <stdlib.h>

void buggy_lib_func(void) {
    volatile char *p = (volatile char *)malloc(16);
    if (!p) return;
    p[24] = 99; /* выход за границы кучи внутри библиотеки */
    free((void *)p);
}
