#include <stdio.h>

__attribute__((noinline))
void pollute_stack(void) {
    volatile int trash[16];
    for (int i = 0; i < 16; ++i) trash[i] = 0x12345600 + i;
}

__attribute__((noinline))
int read_uninit(void) {
    int x;
    return x;
}

int main(void) {
    pollute_stack();
    printf("read_uninit() = %d (0x%x)\n", read_uninit(), (unsigned)read_uninit());
    return 0;
}
