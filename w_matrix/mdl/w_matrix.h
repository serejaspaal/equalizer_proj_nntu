#ifndef W_MATRIX_H
#define W_MATRIX_H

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
    long long m11_re, m11_im;
    long long m12_re, m12_im;
    long long m21_re, m21_im;
    long long m22_re, m22_im;
} m_matrix_t;

typedef struct {
    int sat_m11_re, sat_m11_im;
    int sat_m12_re, sat_m12_im;
    int sat_m21_re, sat_m21_im;
    int sat_m22_re, sat_m22_im;
} m_matrix_sat_t;

typedef struct {
    long long w11_re, w11_im;
    long long w12_re, w12_im;
    long long w21_re, w21_im;
    long long w22_re, w22_im;
} w_matrix_t;

typedef struct {
    int sat_w11_re, sat_w11_im;
    int sat_w12_re, sat_w12_im;
    int sat_w21_re, sat_w21_im;
    int sat_w22_re, sat_w22_im;
} w_matrix_sat_t;

// Структуры cmult_matrix_on_real (не трогаем до мержа ветки Сергея)
typedef struct {
    long long det_inv;
    long long m11_re, m11_im;
    long long m12_re, m12_im;
    long long m21_re, m21_im;
    long long m22_re, m22_im;
} cmult_in;

typedef struct {
    long long w11_re, w11_im;
    long long w12_re, w12_im;
    long long w21_re, w21_im;
    long long w22_re, w22_im;
    int o_sat_w11_re, o_sat_w11_im;
    int o_sat_w12_re, o_sat_w12_im;
    int o_sat_w21_re, o_sat_w21_im;
    int o_sat_w22_re, o_sat_w22_im;
} cmult_out;

long long a_det(const a_matrix_t *mat, int a_width, int det_width, int *o_det_sat, int *o_sum_udf);
void func_reverse(int IN_WIDTH, int FRAC_WIDTH, long long i_x, int USE_INTRP, int INTRP_WIDTH, long long *o_result, int *o_inf);
void round(long long i_data, int in_width, int out_width, int in_signed, int clip_width, long long *o_data, int *o_sat);
void m_matrix(const h_matrix_t *h, const a_matrix_t *a, int a_width, int h_width, int m_width, int m_clip, m_matrix_t *m, m_matrix_sat_t *sat);
void cmult_matrix_on_real(int DET_WIDTH, int M_WIDTH, int W_WIDTH, int W_CLIP, const cmult_in *in, cmult_out *out);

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