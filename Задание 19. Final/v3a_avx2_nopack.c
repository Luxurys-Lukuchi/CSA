#include <immintrin.h>
#include <stddef.h>
#include "sgemm.h"

#define MR 6
#define NR 16
#define MC 240
#define KC 256
#define NC 1024

const char *sgemm_version_name(void) {
    return "v3a_avx2_nopack";
}

static void kernel_6x16_nopack(int kc, const float * restrict A, int lda,
                               const float * restrict B, int ldb,
                               float * restrict C, int ldc, int first_k) {
    __m256 c00, c01, c10, c11, c20, c21, c30, c31, c40, c41, c50, c51;

    if (first_k) {
        c00 = _mm256_setzero_ps(); c01 = _mm256_setzero_ps();
        c10 = _mm256_setzero_ps(); c11 = _mm256_setzero_ps();
        c20 = _mm256_setzero_ps(); c21 = _mm256_setzero_ps();
        c30 = _mm256_setzero_ps(); c31 = _mm256_setzero_ps();
        c40 = _mm256_setzero_ps(); c41 = _mm256_setzero_ps();
        c50 = _mm256_setzero_ps(); c51 = _mm256_setzero_ps();
    } else {
        c00 = _mm256_loadu_ps(C + 0 * (size_t)ldc); c01 = _mm256_loadu_ps(C + 0 * (size_t)ldc + 8);
        c10 = _mm256_loadu_ps(C + 1 * (size_t)ldc); c11 = _mm256_loadu_ps(C + 1 * (size_t)ldc + 8);
        c20 = _mm256_loadu_ps(C + 2 * (size_t)ldc); c21 = _mm256_loadu_ps(C + 2 * (size_t)ldc + 8);
        c30 = _mm256_loadu_ps(C + 3 * (size_t)ldc); c31 = _mm256_loadu_ps(C + 3 * (size_t)ldc + 8);
        c40 = _mm256_loadu_ps(C + 4 * (size_t)ldc); c41 = _mm256_loadu_ps(C + 4 * (size_t)ldc + 8);
        c50 = _mm256_loadu_ps(C + 5 * (size_t)ldc); c51 = _mm256_loadu_ps(C + 5 * (size_t)ldc + 8);
    }

    const float *a0 = A + 0 * (size_t)lda;
    const float *a1 = A + 1 * (size_t)lda;
    const float *a2 = A + 2 * (size_t)lda;
    const float *a3 = A + 3 * (size_t)lda;
    const float *a4 = A + 4 * (size_t)lda;
    const float *a5 = A + 5 * (size_t)lda;

    for (int p = 0; p < kc; p++) {
        const float *bp = B + (size_t)p * ldb;
        __m256 b0 = _mm256_loadu_ps(bp);
        __m256 b1 = _mm256_loadu_ps(bp + 8);

        __m256 va0 = _mm256_broadcast_ss(a0 + p);
        c00 = _mm256_fmadd_ps(va0, b0, c00); c01 = _mm256_fmadd_ps(va0, b1, c01);

        __m256 va1 = _mm256_broadcast_ss(a1 + p);
        c10 = _mm256_fmadd_ps(va1, b0, c10); c11 = _mm256_fmadd_ps(va1, b1, c11);

        __m256 va2 = _mm256_broadcast_ss(a2 + p);
        c20 = _mm256_fmadd_ps(va2, b0, c20); c21 = _mm256_fmadd_ps(va2, b1, c21);

        __m256 va3 = _mm256_broadcast_ss(a3 + p);
        c30 = _mm256_fmadd_ps(va3, b0, c30); c31 = _mm256_fmadd_ps(va3, b1, c31);

        __m256 va4 = _mm256_broadcast_ss(a4 + p);
        c40 = _mm256_fmadd_ps(va4, b0, c40); c41 = _mm256_fmadd_ps(va4, b1, c41);

        __m256 va5 = _mm256_broadcast_ss(a5 + p);
        c50 = _mm256_fmadd_ps(va5, b0, c50); c51 = _mm256_fmadd_ps(va5, b1, c51);
    }

    _mm256_storeu_ps(C + 0 * (size_t)ldc, c00); _mm256_storeu_ps(C + 0 * (size_t)ldc + 8, c01);
    _mm256_storeu_ps(C + 1 * (size_t)ldc, c10); _mm256_storeu_ps(C + 1 * (size_t)ldc + 8, c11);
    _mm256_storeu_ps(C + 2 * (size_t)ldc, c20); _mm256_storeu_ps(C + 2 * (size_t)ldc + 8, c21);
    _mm256_storeu_ps(C + 3 * (size_t)ldc, c30); _mm256_storeu_ps(C + 3 * (size_t)ldc + 8, c31);
    _mm256_storeu_ps(C + 4 * (size_t)ldc, c40); _mm256_storeu_ps(C + 4 * (size_t)ldc + 8, c41);
    _mm256_storeu_ps(C + 5 * (size_t)ldc, c50); _mm256_storeu_ps(C + 5 * (size_t)ldc + 8, c51);
}

void sgemm_compute(int n, const float * restrict A, const float * restrict B, float * restrict C) {
    for (int jc = 0; jc < n; jc += NC) {
        int nc = (jc + NC <= n) ? NC : (n - jc);
        for (int pc = 0; pc < n; pc += KC) {
            int kc = (pc + KC <= n) ? KC : (n - pc);
            int first_k = (pc == 0);
            for (int ic = 0; ic < n; ic += MC) {
                int mc = (ic + MC <= n) ? MC : (n - ic);
                for (int jr = 0; jr < nc; jr += NR) {
                    int nr = (jr + NR <= nc) ? NR : (nc - jr);
                    for (int ir = 0; ir < mc; ir += MR) {
                        int mr = (ir + MR <= mc) ? MR : (mc - ir);
                        const float *At = A + (size_t)(ic + ir) * n + pc;
                        const float *Bt = B + (size_t)pc * n + (jc + jr);
                        float *Ct = C + (size_t)(ic + ir) * n + (jc + jr);
                        if (mr == MR && nr == NR) {
                            kernel_6x16_nopack(kc, At, n, Bt, n, Ct, n, first_k);
                        } else {
                            for (int r = 0; r < mr; r++) {
                                float *cr = Ct + (size_t)r * n;
                                if (first_k) {
                                    for (int c = 0; c < nr; c++) cr[c] = 0.0f;
                                }
                                for (int p = 0; p < kc; p++) {
                                    float a_val = At[(size_t)r * n + p];
                                    const float *bp = Bt + (size_t)p * n;
                                    for (int c = 0; c < nr; c++) {
                                        cr[c] += a_val * bp[c];
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}