#include <stdio.h>

static inline long add_inline_asm(long a, long b) {
    long res = a;
    __asm__("add %1, %0" : "+r"(res) : "r"(b));
    return res;
}

__attribute__((noinline)) long test_const_plain(void) { return 100L + (-42L); }
__attribute__((noinline)) long test_const_asm(void)   { return add_inline_asm(100L, -42L); }

int main(void) {
    long pairs[][2] = {{10, 25}, {-15, 7}, {-100, -250}, {1000000000000L, -1L}};
    for (int i = 0; i < 4; ++i) {
        long a = pairs[i][0], b = pairs[i][1];
        printf("%ld + %ld = %ld (check: %ld)\n", a, b, add_inline_asm(a, b), a + b);
    }
    printf("const plain=%ld, const asm=%ld\n", test_const_plain(), test_const_asm());
    return 0;
}
