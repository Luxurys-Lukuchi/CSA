#include <cstddef>

void cond_branchy(int a, int* p) {
    if (p && a > 0) {
        *p += a;
    }
}

void cond_goto(int a, int* p) {
    if (!p) goto done;
    if (a <= 0) goto done;
    *p += a;
done:
    return;
}

void cond_branchless(int a, int* p) {
    if (p != nullptr) {
        *p += (a > 0) * a;
    }
}
