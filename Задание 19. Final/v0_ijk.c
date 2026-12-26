#include <stddef.h>
#include "sgemm.h"

const char *sgemm_version_name(void) {
    return "v0_ijk";
}

void sgemm_compute(int n, const float *A, const float *B, float *C) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            float sum = 0.0f;
            for (int k = 0; k < n; k++) {
                sum += A[(size_t)i * n + k] * B[(size_t)k * n + j];
            }
            C[(size_t)i * n + j] = sum;
        }
    }
}