#ifndef W_MATRIX_H
#define W_MATRIX_H

#include "../../cmult_matrix_on_real/mdl/cmult_matrix_on_real.h"

typedef struct {
    long long a11;
    long long a22;
    long long a12_re;
    long long a12_im;
} a_matrix_t;

typedef struct {
    long long h11_re, h11_im;
    long long h12_re, h12_im;
    long long h21_re, h21_im;
    long long h22_re, h22_im;
} h_matrix_t;

typedef struct {
    int sat_m11_re, sat_m11_im;
    int sat_m12_re, sat_m12_im;
    int sat_m21_re, sat_m21_im;
    int sat_m22_re, sat_m22_im;
} m_matrix_sat_t;

long long a_det(const a_matrix_t *mat, int a_width, int det_width, int *o_det_sat, int *o_sum_udf);
void func_reverse(int IN_WIDTH, int FRAC_WIDTH, long long i_x, int USE_INTRP, int INTRP_WIDTH, long long *o_result, int *o_inf);
void m_matrix(const h_matrix_t *h, const a_matrix_t *a, int a_width, int h_width, int m_width, int m_clip, m_matrix_t *m, m_matrix_sat_t *sat);

void w_matrix(
    const h_matrix_t *h,
    const a_matrix_t *a,
    int a_width,
    int h_width,
    int det_width,
    int frac_width,
    int use_intrp,
    int intrp_width,
    int det_inv_width,
    int det_inv_round_width,
    int det_inv_clip_width,
    int m_width,
    int m_clip,
    int w_width,
    int w_clip,
    w_matrix_t *w,
    w_matrix_sat_t *sat
);

#endif // W_MATRIX_H