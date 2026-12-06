#include <stdio.h>

int main(int argc, char **argv) {
    (void)argv;
    int local[100];
    for (int i = 0; i < 100; ++i) local[i] = i + argc;
    int v = local[argc + 100];
    printf("%d\n", v);
    return 0;
}
