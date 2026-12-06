#include <stdio.h>

int a[100];

int main(int argc, char **argv) {
    (void)argv;
    int v = a[argc + 100];
    printf("%d\n", v);
    return 0;
}
