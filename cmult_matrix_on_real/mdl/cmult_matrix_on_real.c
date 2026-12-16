#include "cmult_matrix_on_real.h"
#include "../../lib/common/mdl/lib.h"

void cmult_matrix_on_real(
    int   DET_WIDTH,
    int   M_WIDTH,
    int   W_WIDTH,
    int   W_CLIP,
    long long det_inv,
    const m_matrix_t *in,
    w_matrix_t *out_w,
    w_matrix_sat_t *out_sat)
{
    int o_sat[4][2] = {};
    cmplx m_array[4] = {
        {in->m11_re, in->m11_im},
        {in->m12_re, in->m12_im},
        {in->m21_re, in->m21_im},
        {in->m22_re, in->m22_im},
    };
    cmplx w_array[4] = {};
    long long cmult_a_real_out_re[4];
    long long cmult_a_real_out_im[4];

    int i;
    for (i = 0; i<4; i++){
        cmult_a_real(det_inv, m_array[i].re, m_array[i].im,
                     &cmult_a_real_out_re[i], &cmult_a_real_out_im[i]);
        long long cmult_a_real_out_re_drop = cmult_a_real_out_re[i];//& ((1LL << (2 * DET_WIDTH)) - 1);
        long long cmult_a_real_out_im_drop = cmult_a_real_out_im[i]; //& ((1LL << (2 * DET_WIDTH)) - 1);
        round(cmult_a_real_out_re_drop, M_WIDTH + DET_WIDTH, W_WIDTH, 1, W_CLIP, &w_array[i].re, &o_sat[i][0]);
        round(cmult_a_real_out_im_drop, M_WIDTH + DET_WIDTH, W_WIDTH, 1, W_CLIP, &w_array[i].im, &o_sat[i][1]);
    }
    out_w->w11_re = w_array[0].re;
    out_w->w11_im = w_array[0].im;
    out_sat->sat_w11_re = o_sat[0][0];
    out_sat->sat_w11_im = o_sat[0][1];

    out_w->w12_re = w_array[1].re;
    out_w->w12_im = w_array[1].im;
    out_sat->sat_w12_re = o_sat[1][0];
    out_sat->sat_w12_im = o_sat[1][1];

    out_w->w21_re = w_array[2].re;
    out_w->w21_im = w_array[2].im;
    out_sat->sat_w21_re = o_sat[2][0];
    out_sat->sat_w21_im = o_sat[2][1];

    out_w->w22_re = w_array[3].re;
    out_w->w22_im = w_array[3].im;
    out_sat->sat_w22_re = o_sat[3][0];
    out_sat->sat_w22_im = o_sat[3][1];

    return;
}
