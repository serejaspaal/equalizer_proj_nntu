#include "w_matrix.h"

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
) {
    int det_sat = 0, det_udf = 0;
    long long det_a = a_det(a, a_width, det_width, &det_sat, &det_udf);

    long long det_inv = 0;
    int det_inv_inf = 0;
    func_reverse(det_width, 2 * frac_width, det_a, use_intrp, intrp_width, &det_inv, &det_inv_inf);

    long long det_inv_round = 0;
    int sat_det_inv = 0;
    round(det_inv, det_inv_width, det_inv_round_width, 0, det_inv_clip_width, &det_inv_round, &sat_det_inv);

    m_matrix_t m_out;
    m_matrix_sat_t m_sat;
    m_matrix(h, a, a_width, h_width, m_width, m_clip, &m_out, &m_sat);

    cmult_in cm_in = {
        det_inv_round,
        m_out.m11_re, m_out.m11_im,
        m_out.m12_re, m_out.m12_im,
        m_out.m21_re, m_out.m21_im,
        m_out.m22_re, m_out.m22_im
    };
    cmult_out cm_out;
    cmult_matrix_on_real(det_inv_round_width, m_width, w_width, w_clip, &cm_in, &cm_out);

    w->w11_re = cm_out.w11_re; w->w11_im = cm_out.w11_im;
    w->w12_re = cm_out.w12_re; w->w12_im = cm_out.w12_im;
    w->w21_re = cm_out.w21_re; w->w21_im = cm_out.w21_im;
    w->w22_re = cm_out.w22_re; w->w22_im = cm_out.w22_im;

    sat->sat_w11_re = cm_out.o_sat_w11_re; sat->sat_w11_im = cm_out.o_sat_w11_im;
    sat->sat_w12_re = cm_out.o_sat_w12_re; sat->sat_w12_im = cm_out.o_sat_w12_im;
    sat->sat_w21_re = cm_out.o_sat_w21_re; sat->sat_w21_im = cm_out.o_sat_w21_im;
    sat->sat_w22_re = cm_out.o_sat_w22_re; sat->sat_w22_im = cm_out.o_sat_w22_im;
}