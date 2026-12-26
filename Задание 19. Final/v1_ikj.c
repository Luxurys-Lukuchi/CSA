#include <stddef.h>
#include <string.h>
#include "sgemm.h"

const char *sgemm_version_name(void) {
    return "v1_ikj";
}

void sgemm_compute(int n, const float * restrict A, const float * restrict B, float * restrict C) {
    memset(C, 0, (size_t)n * (size_t)n * sizeof(float));
    for (int i = 0; i < n; i++) {
        float * restrict ci = C + (size_t)i * n;
        const float * restrict ai = A + (size_t)i * n;
        for (int k = 0; k < n; k++) {
            float aik = ai[k];
            const float * restrict bk = B + (size_t)k * n;
            for (int j = 0; j < n; j++) {
                ci[j] += aik * bk[j];
            }
        }
    }
}