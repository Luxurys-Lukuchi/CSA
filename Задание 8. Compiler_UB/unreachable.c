#include <stdio.h>

__attribute__((noinline))
int switch_plain(int x) {
    switch (x) {
        case 0: return 10;
        case 1: return 20;
        case 2: return 30;
        default: return -1;
    }
}

__attribute__((noinline))
int switch_unreachable(int x) {
    switch (x) {
        case 0: return 10;
        case 1: return 20;
        case 2: return 30;
        default: __builtin_unreachable();
    }
}

int main(void) {
    volatile int bad = 5;
    printf("switch_plain(5) = %d\n", switch_plain(bad));
    printf("switch_unreachable(5) = %d\n", switch_unreachable(bad));
    return 0;
}
