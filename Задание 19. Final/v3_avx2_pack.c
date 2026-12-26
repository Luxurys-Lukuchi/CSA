#include <immintrin.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include "sgemm.h"

/* Параметры блокирования под AMD Zen 2 (L1D=32КБ, L2=512КБ, L3=4МБ/CCX) */
#define MR 6
#define NR 16
#define MC 240   /* кратно MR (6): MC*KC*4 = 240 КБ -> помещается в L2 */
#define KC 256   /* KC*NR*4 = 16 КБ -> микропанель B помещается в L1D  */
#define NC 1024  /* кратно NR (16): KC*NC*4 = 1 МБ -> помещается в L3  */

const char *sgemm_version_name(void) {
    return "v3_avx2_pack";
}

static float *alloc_aligned64(size_t floats, void **raw_out) {
    void *raw = malloc(floats * sizeof(float) + 64u);
    if (!raw) {
        *raw_out = NULL;
        return NULL;
    }
    uintptr_t p = ((uintptr_t)raw + 63u) & ~(uintptr_t)63u;
    *raw_out = raw;
    return (float *)p;
}

/* Упаковка панели A (mc x kc) в последовательные микропанели MR x kc */
static void pack_A(int mc, int kc, const float * restrict A, int lda, float * restrict Ap) {
    for (int i = 0; i < mc; i += MR) {
        int mr = (i + MR <= mc) ? MR : (mc - i);
        if (mr == MR) {
            const float *a0 = A + (size_t)(i + 0) * lda;
            const float *a1 = A + (size_t)(i + 1) * lda;
            const float *a2 = A + (size_t)(i + 2) * lda;
            const float *a3 = A + (size_t)(i + 3) * lda;
            const float *a4 = A + (size_t)(i + 4) * lda;
            const float *a5 = A + (size_t)(i + 5) * lda;
            for (int p = 0; p < kc; p++) {
                Ap[0] = a0[p];
                Ap[1] = a1[p];
                Ap[2] = a2[p];
                Ap[3] = a3[p];
                Ap[4] = a4[p];
                Ap[5] = a5[p];
                Ap += MR;
            }
        } else {
            for (int p = 0; p < kc; p++) {
                for (int r = 0; r < mr; r++) {
                    Ap[r] = A[(size_t)(i + r) * lda + p];
                }
                for (int r = mr; r < MR; r++) {
                    Ap[r] = 0.0f;
                }
                Ap += MR;
            }
        }
    }
}

/* Упаковка панели B (kc x nc) в последовательные микропанели kc x NR */
static void pack_B(int kc, int nc, const float * restrict B, int ldb, float * restrict Bp) {
    for (int j = 0; j < nc; j += NR) {
        int nr = (j + NR <= nc) ? NR : (nc - j);
        if (nr == NR) {
            for (int p = 0; p < kc; p++) {
                const float *src = B + (size_t)p * ldb + j;
                __m256 v0 = _mm256_loadu_ps(src);
                __m256 v1 = _mm256_loadu_ps(src + 8);
                _mm256_store_ps(Bp, v0);
                _mm256_store_ps(Bp + 8, v1);
                Bp += NR;
            }
        } else {
            for (int p = 0; p < kc; p++) {
                const float *src = B + (size_t)p * ldb + j;
                for (int c = 0; c < nr; c++) {
                    Bp[c] = src[c];
                }
                for (int c = nr; c < NR; c++) {
                    Bp[c] = 0.0f;
                }
                Bp += NR;
            }
        }
    }
}

/* Микроядро 6x16: 12 YMM-аккумуляторов, 2 YMM под B, broadcast A */
static void kernel_6x16(int kc, const float * restrict Ap, const float * restrict Bp,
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
        c00 = _mm256_loadu_ps(C + 0 * (size_t)ldc);     c01 = _mm256_loadu_ps(C + 0 * (size_t)ldc + 8);
        c10 = _mm256_loadu_ps(C + 1 * (size_t)ldc);     c11 = _mm256_loadu_ps(C + 1 * (size_t)ldc + 8);
        c20 = _mm256_loadu_ps(C + 2 * (size_t)ldc);     c21 = _mm256_loadu_ps(C + 2 * (size_t)ldc + 8);
        c30 = _mm256_loadu_ps(C + 3 * (size_t)ldc);     c31 = _mm256_loadu_ps(C + 3 * (size_t)ldc + 8);
        c40 = _mm256_loadu_ps(C + 4 * (size_t)ldc);     c41 = _mm256_loadu_ps(C + 4 * (size_t)ldc + 8);
        c50 = _mm256_loadu_ps(C + 5 * (size_t)ldc);     c51 = _mm256_loadu_ps(C + 5 * (size_t)ldc + 8);
    }

    for (int p = 0; p < kc; p++) {
        __m256 b0 = _mm256_load_ps(Bp);
        __m256 b1 = _mm256_load_ps(Bp + 8);

        __m256 a0 = _mm256_broadcast_ss(Ap + 0);
        c00 = _mm256_fmadd_ps(a0, b0, c00);
        c01 = _mm256_fmadd_ps(a0, b1, c01);

        __m256 a1 = _mm256_broadcast_ss(Ap + 1);
        c10 = _mm256_fmadd_ps(a1, b0, c10);
        c11 = _mm256_fmadd_ps(a1, b1, c11);

        __m256 a2 = _mm256_broadcast_ss(Ap + 2);
        c20 = _mm256_fmadd_ps(a2, b0, c20);
        c21 = _mm256_fmadd_ps(a2, b1, c21);

        __m256 a3 = _mm256_broadcast_ss(Ap + 3);
        c30 = _mm256_fmadd_ps(a3, b0, c30);
        c31 = _mm256_fmadd_ps(a3, b1, c31);

        __m256 a4 = _mm256_broadcast_ss(Ap + 4);
        c40 = _mm256_fmadd_ps(a4, b0, c40);
        c41 = _mm256_fmadd_ps(a4, b1, c41);

        __m256 a5 = _mm256_broadcast_ss(Ap + 5);
        c50 = _mm256_fmadd_ps(a5, b0, c50);
        c51 = _mm256_fmadd_ps(a5, b1, c51);

        Ap += MR;
        Bp += NR;
    }

    _mm256_storeu_ps(C + 0 * (size_t)ldc, c00); _mm256_storeu_ps(C + 0 * (size_t)ldc + 8, c01);
    _mm256_storeu_ps(C + 1 * (size_t)ldc, c10); _mm256_storeu_ps(C + 1 * (size_t)ldc + 8, c11);
    _mm256_storeu_ps(C + 2 * (size_t)ldc, c20); _mm256_storeu_ps(C + 2 * (size_t)ldc + 8, c21);
    _mm256_storeu_ps(C + 3 * (size_t)ldc, c30); _mm256_storeu_ps(C + 3 * (size_t)ldc + 8, c31);
    _mm256_storeu_ps(C + 4 * (size_t)ldc, c40); _mm256_storeu_ps(C + 4 * (size_t)ldc + 8, c41);
    _mm256_storeu_ps(C + 5 * (size_t)ldc, c50); _mm256_storeu_ps(C + 5 * (size_t)ldc + 8, c51);
}

void sgemm_compute(int n, const float * restrict A, const float * restrict B, float * restrict C) {
    void *rawA = NULL, *rawB = NULL;
    float *packA = alloc_aligned64((size_t)(MC + MR) * KC, &rawA);
    float *packB = alloc_aligned64((size_t)KC * (NC + NR), &rawB);
    if (!packA || !packB) {
        free(rawA);
        free(rawB);
        return;
    }

    _Alignas(32) float c_buf[MR * NR];

    for (int jc = 0; jc < n; jc += NC) {
        int nc = (jc + NC <= n) ? NC : (n - jc);
        for (int pc = 0; pc < n; pc += KC) {
            int kc = (pc + KC <= n) ? KC : (n - pc);
            int first_k = (pc == 0);

            pack_B(kc, nc, B + (size_t)pc * n + jc, n, packB);

            for (int ic = 0; ic < n; ic += MC) {
                int mc = (ic + MC <= n) ? MC : (n - ic);
                pack_A(mc, kc, A + (size_t)ic * n + pc, n, packA);

                for (int jr = 0; jr < nc; jr += NR) {
                    int nr = (jr + NR <= nc) ? NR : (nc - jr);
                    const float *Bp_panel = packB + (size_t)jr * kc;

                    for (int ir = 0; ir < mc; ir += MR) {
                        int mr = (ir + MR <= mc) ? MR : (mc - ir);
                        const float *Ap_panel = packA + (size_t)ir * kc;
                        float *C_tile = C + (size_t)(ic + ir) * n + (jc + jr);

                        if (mr == MR && nr == NR) {
                            kernel_6x16(kc, Ap_panel, Bp_panel, C_tile, n, first_k);
                        } else {
                            kernel_6x16(kc, Ap_panel, Bp_panel, c_buf, NR, 1);
                            if (first_k) {
                                for (int r = 0; r < mr; r++) {
                                    for (int c = 0; c < nr; c++) {
                                        C_tile[(size_t)r * n + c] = c_buf[r * NR + c];
                                    }
                                }
                            } else {
                                for (int r = 0; r < mr; r++) {
                                    for (int c = 0; c < nr; c++) {
                                        C_tile[(size_t)r * n + c] += c_buf[r * NR + c];
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    free(rawA);
    free(rawB);
}