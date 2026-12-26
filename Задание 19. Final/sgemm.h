#ifndef SGEMM_H
#define SGEMM_H

const char *sgemm_version_name(void);
void sgemm_compute(int n, const float *A, const float *B, float *C);

#endif