#include <stddef.h>
#include <string.h>
#include "sgemm.h"

#define BM 64
#define BK 64
#define BN 64

const char *sgemm_version_name(void) {
    return "v2_blocked";
}

void sgemm_compute(int n, const float * restrict A, const float * restrict B, float * restrict C) {
    memset(C, 0, (size_t)n * (size_t)n * sizeof(float));
    for (int i0 = 0; i0 < n; i0 += BM) {
        int i_end = (i0 + BM < n) ? (i0 + BM) : n;
        for (int k0 = 0; k0 < n; k0 += BK) {
            int k_end = (k0 + BK < n) ? (k0 + BK) : n;
            for (int j0 = 0; j0 < n; j0 += BN) {
                int j_end = (j0 + BN < n) ? (j0 + BN) : n;
                for (int i = i0; i < i_end; i++) {
                    float * restrict ci = C + (size_t)i * n;
                    const float * restrict ai = A + (size_t)i * n;
                    for (int k = k0; k < k_end; k++) {
                        float aik = ai[k];
                        const float * restrict bk = B + (size_t)k * n;
                        for (int j = j0; j < j_end; j++) {
                            ci[j] += aik * bk[j];
                        }
                    }
                }
            }
        }
    }
}