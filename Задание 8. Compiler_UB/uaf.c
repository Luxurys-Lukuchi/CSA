#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int *p = (int *)malloc(4 * sizeof(int));
    if (!p) return 1;
    p[0] = 123;
    free(p);
    printf("%d\n", p[0]);
    return 0;
}
