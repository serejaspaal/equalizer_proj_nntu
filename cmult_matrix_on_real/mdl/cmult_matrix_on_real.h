#ifndef CMULT_MATRIX_ON_REAL_H
#define CMULT_MATRIX_ON_REAL_H

typedef struct {
    long long re;
    long long im;
} cmplx;

typedef struct {
    long long m11_re, m11_im;
    long long m12_re, m12_im;
    long long m21_re, m21_im;
    long long m22_re, m22_im;
} m_matrix_t;

typedef struct {
    long long w11_re, w11_im;
    long long w12_re, w12_im;
    long long w21_re, w21_im;
    long long w22_re, w22_im;
} w_matrix_t;

typedef struct {
    long long sat_w11_re, sat_w11_im;
    long long sat_w12_re, sat_w12_im;
    long long sat_w21_re, sat_w21_im;
    long long sat_w22_re, sat_w22_im;
} w_matrix_sat_t;

void cmult_matrix_on_real(
    int   DET_WIDTH,
    int   M_WIDTH,
    int   W_WIDTH,
    int   W_CLIP,
    long long det_inv,
    const m_matrix_t *in,
    w_matrix_t *out_w,
    w_matrix_sat_t *out_sat
);

void cmult_a_real(long long a, long long x1, long long y1, long long *out_re, long long *out_im);
void round(long long i_data, int in_width, int out_width, int in_signed, int clip_width, long long *o_data, int *o_sat);

#endif
