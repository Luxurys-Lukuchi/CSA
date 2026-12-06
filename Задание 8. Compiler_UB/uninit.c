#include <stdio.h>

int main(int argc, char **argv) {
    (void)argv;
    int a[2];
    a[1] = 1;
    if (a[argc != 1]) {
        printf("branch taken\n");
    }
    return 0;
}
