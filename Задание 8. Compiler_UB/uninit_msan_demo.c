#include <stdio.h>

__attribute__((noinline))
void init_second(int *arr) {
    arr[1] = 1;
}

int main(int argc, char **argv) {
    (void)argv;
    int a[2];
    init_second(a);
    if (a[argc != 1]) {
        printf("branch taken\n");
    }
    return 0;
}
