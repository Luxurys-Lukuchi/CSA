#include <immintrin.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#ifdef _OPENMP
#include <omp.h>
#endif
#include "sgemm.h"

#define MR 6
#define NR 16
#define MC 240
#define KC 256
#define NC 1024

const char *sgemm_version_name(void) {
    return "v5_omp_tuned";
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

static void pack_A_strip(int mr, int kc, const float * restrict A, int lda, float * restrict Ap) {
    if (mr == MR) {
        const float *a0 = A + 0 * (size_t)lda;
        const float *a1 = A + 1 * (size_t)lda;
        const float *a2 = A + 2 * (size_t)lda;
        const float *a3 = A + 3 * (size_t)lda;
        const float *a4 = A + 4 * (size_t)lda;
        const float *a5 = A + 5 * (size_t)lda;
        for (int p = 0; p < kc; p++) {
            Ap[0] = a0[p]; Ap[1] = a1[p]; Ap[2] = a2[p];
            Ap[3] = a3[p]; Ap[4] = a4[p]; Ap[5] = a5[p];
            Ap += MR;
        }
    } else {
        for (int p = 0; p < kc; p++) {
            for (int r = 0; r < mr; r++) Ap[r] = A[(size_t)r * lda + p];
            for (int r = mr; r < MR; r++) Ap[r] = 0.0f;
            Ap += MR;
        }
    }
}

static void pack_B_strip(int kc, int nr, const float * restrict B, int ldb, float * restrict Bp) {
    if (nr == NR) {
        for (int p = 0; p < kc; p++) {
            const float *src = B + (size_t)p * ldb;
            __m256 v0 = _mm256_loadu_ps(src);
            __m256 v1 = _mm256_loadu_ps(src + 8);
            _mm256_store_ps(Bp, v0);
            _mm256_store_ps(Bp + 8, v1);
            Bp += NR;
        }
    } else {
        for (int p = 0; p < kc; p++) {
            const float *src = B + (size_t)p * ldb;
            for (int c = 0; c < nr; c++) Bp[c] = src[c];
            for (int c = nr; c < NR; c++) Bp[c] = 0.0f;
            Bp += NR;
        }
    }
}

#define FMA_STEP(Ap_ptr, Bp_ptr) do { \
    __m256 b0 = _mm256_load_ps((Bp_ptr)); \
    __m256 b1 = _mm256_load_ps((Bp_ptr) + 8); \
    __m256 a0 = _mm256_broadcast_ss((Ap_ptr) + 0); \
    c00 = _mm256_fmadd_ps(a0, b0, c00); c01 = _mm256_fmadd_ps(a0, b1, c01); \
    __m256 a1 = _mm256_broadcast_ss((Ap_ptr) + 1); \
    c10 = _mm256_fmadd_ps(a1, b0, c10); c11 = _mm256_fmadd_ps(a1, b1, c11); \
    __m256 a2 = _mm256_broadcast_ss((Ap_ptr) + 2); \
    c20 = _mm256_fmadd_ps(a2, b0, c20); c21 = _mm256_fmadd_ps(a2, b1, c21); \
    __m256 a3 = _mm256_broadcast_ss((Ap_ptr) + 3); \
    c30 = _mm256_fmadd_ps(a3, b0, c30); c31 = _mm256_fmadd_ps(a3, b1, c31); \
    __m256 a4 = _mm256_broadcast_ss((Ap_ptr) + 4); \
    c40 = _mm256_fmadd_ps(a4, b0, c40); c41 = _mm256_fmadd_ps(a4, b1, c41); \
    __m256 a5 = _mm256_broadcast_ss((Ap_ptr) + 5); \
    c50 = _mm256_fmadd_ps(a5, b0, c50); c51 = _mm256_fmadd_ps(a5, b1, c51); \
} while (0)

static void kernel_6x16_tuned(int kc, const float * restrict Ap, const float * restrict Bp,
                              float * restrict C, int ldc, int first_k) {
    __m256 c00, c01, c10, c11, c20, c21, c30, c31, c40, c41, c50, c51;

    _mm_prefetch((const char *)(C + 0 * (size_t)ldc), _MM_HINT_T0);
    _mm_prefetch((const char *)(C + 1 * (size_t)ldc), _MM_HINT_T0);
    _mm_prefetch((const char *)(C + 2 * (size_t)ldc), _MM_HINT_T0);
    _mm_prefetch((const char *)(C + 3 * (size_t)ldc), _MM_HINT_T0);
    _mm_prefetch((const char *)(C + 4 * (size_t)ldc), _MM_HINT_T0);
    _mm_prefetch((const char *)(C + 5 * (size_t)ldc), _MM_HINT_T0);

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

    int p = 0;
    for (; p + 3 < kc; p += 4) {
        _mm_prefetch((const char *)(Ap + 16 * MR), _MM_HINT_T0);
        _mm_prefetch((const char *)(Bp + 16 * NR), _MM_HINT_T0);
        FMA_STEP(Ap + 0 * MR, Bp + 0 * NR);
        FMA_STEP(Ap + 1 * MR, Bp + 1 * NR);
        FMA_STEP(Ap + 2 * MR, Bp + 2 * NR);
        FMA_STEP(Ap + 3 * MR, Bp + 3 * NR);
        Ap += 4 * MR;
        Bp += 4 * NR;
    }
    for (; p < kc; p++) {
        FMA_STEP(Ap, Bp);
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

    #pragma omp parallel if(n >= 128)
    {
        _Alignas(32) float c_buf[MR * NR];

        for (int jc = 0; jc < n; jc += NC) {
            int nc = (jc + NC <= n) ? NC : (n - jc);
            for (int pc = 0; pc < n; pc += KC) {
                int kc = (pc + KC <= n) ? KC : (n - pc);
                int first_k = (pc == 0);

                #pragma omp for schedule(static)
                for (int j = 0; j < nc; j += NR) {
                    int nr = (j + NR <= nc) ? NR : (nc - j);
                    pack_B_strip(kc, nr, B + (size_t)pc * n + (jc + j), n, packB + (size_t)j * kc);
                }

                for (int ic = 0; ic < n; ic += MC) {
                    int mc = (ic + MC <= n) ? MC : (n - ic);

                    #pragma omp for schedule(static)
                    for (int i = 0; i < mc; i += MR) {
                        int mr = (i + MR <= mc) ? MR : (mc - i);
                        pack_A_strip(mr, kc, A + (size_t)(ic + i) * n + pc, n, packA + (size_t)i * kc);
                    }

                    #pragma omp for schedule(static)
                    for (int ir = 0; ir < mc; ir += MR) {
                        int mr = (ir + MR <= mc) ? MR : (mc - ir);
                        const float *Ap_panel = packA + (size_t)ir * kc;

                        for (int jr = 0; jr < nc; jr += NR) {
                            int nr = (jr + NR <= nc) ? NR : (nc - jr);
                            const float *Bp_panel = packB + (size_t)jr * kc;
                            float *C_tile = C + (size_t)(ic + ir) * n + (jc + jr);

                            if (mr == MR && nr == NR) {
                                kernel_6x16_tuned(kc, Ap_panel, Bp_panel, C_tile, n, first_k);
                            } else {
                                kernel_6x16_tuned(kc, Ap_panel, Bp_panel, c_buf, NR, 1);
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
    }

    free(rawA);
    free(rawB);
}