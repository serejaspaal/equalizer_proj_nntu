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
    long long a11, a22;
    long long a12_re, a12_im;
} m_matrix_in_t;

typedef struct {
    long long m11_re, m11_im;
    long long m12_re, m12_im;
    long long m21_re, m21_im;
    long long m22_re, m22_im;
    int sat_m11_re, sat_m11_im;
    int sat_m12_re, sat_m12_im;
    int sat_m21_re, sat_m21_im;
    int sat_m22_re, sat_m22_im;
} m_matrix_out_t;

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
void m_matrix(const m_matrix_in_t *in, int a_width, int h_width, int m_width, int m_clip, m_matrix_out_t *out);
void cmult_matrix_on_real(int DET_WIDTH, int M_WIDTH, int W_WIDTH, int W_CLIP, const cmult_in *in, cmult_out *out);


typedef struct {
    long long h11_re, h11_im;
    long long h12_re, h12_im;
    long long h21_re, h21_im;
    long long h22_re, h22_im;
    long long a11, a22;
    long long a12_re, a12_im;
} w_matrix_in_t;

typedef struct {
    long long w11_re, w11_im;
    long long w12_re, w12_im;
    long long w21_re, w21_im;
    long long w22_re, w22_im;
    int sat_w11_re, sat_w11_im;
    int sat_w12_re, sat_w12_im;
    int sat_w21_re, sat_w21_im;
    int sat_w22_re, sat_w22_im;
} w_matrix_out_t;

void w_matrix(
    const w_matrix_in_t *in,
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
    w_matrix_out_t *out
) {


    a_matrix_t a_in = { in->a11, in->a22, in->a12_re, in->a12_im };
    int det_sat = 0, det_udf = 0;
    long long det_a = a_det(&a_in, a_width, det_width, &det_sat, &det_udf);


    long long det_inv = 0;
    int det_inv_inf = 0;
    func_reverse(det_width, 2 * frac_width, det_a, use_intrp, intrp_width, &det_inv, &det_inv_inf);

    long long det_inv_round = 0;
    int sat_det_inv = 0;
    round(det_inv, det_inv_width, det_inv_round_width, 0, det_inv_clip_width, &det_inv_round, &sat_det_inv);


    m_matrix_in_t m_in = {
        in->h11_re, in->h11_im, in->h12_re, in->h12_im,
        in->h21_re, in->h21_im, in->h22_re, in->h22_im,
        in->a11, in->a22, in->a12_re, in->a12_im
    };
    m_matrix_out_t m_out;
    m_matrix(&m_in, a_width, h_width, m_width, m_clip, &m_out);


    cmult_in cm_in = {
        det_inv_round,
        m_out.m11_re, m_out.m11_im,
        m_out.m12_re, m_out.m12_im,
        m_out.m21_re, m_out.m21_im,
        m_out.m22_re, m_out.m22_im
    };
    cmult_out cm_out;
    cmult_matrix_on_real(det_inv_round_width, m_width, w_width, w_clip, &cm_in, &cm_out);

    // 5. Запись итоговых выходов
    out->w11_re = cm_out.w11_re; out->w11_im = cm_out.w11_im;
    out->w12_re = cm_out.w12_re; out->w12_im = cm_out.w12_im;
    out->w21_re = cm_out.w21_re; out->w21_im = cm_out.w21_im;
    out->w22_re = cm_out.w22_re; out->w22_im = cm_out.w22_im;

    out->sat_w11_re = cm_out.o_sat_w11_re; out->sat_w11_im = cm_out.o_sat_w11_im;
    out->sat_w12_re = cm_out.o_sat_w12_re; out->sat_w12_im = cm_out.o_sat_w12_im;
    out->sat_w21_re = cm_out.o_sat_w21_re; out->sat_w21_im = cm_out.o_sat_w21_im;
    out->sat_w22_re = cm_out.o_sat_w22_re; out->sat_w22_im = cm_out.o_sat_w22_im;
}