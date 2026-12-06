#include <stdlib.h>

int main(void) {
    char *p = (char *)malloc(16);
    if (!p) return 1;
    p[24] = 42;
    free(p);
    return 0;
}
