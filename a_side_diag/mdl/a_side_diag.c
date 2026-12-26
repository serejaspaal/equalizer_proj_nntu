#include "../../lib/common/mdl/lib.h"
#include "a_side_diag.h"

void a_side_diag(
    const h_matrix_t *h_mat,
    int h_width,
    int a_width,
    int a_clip,
    long long *o_a12_re,
    long long *o_a12_im,
    int *o_sat_a12_re,
    int *o_sat_a12_im
)
{
    const int cmult_width = 2 * h_width + 1;
    const int sum_width = cmult_width + 1;

    long long cmult_re_1, cmult_im_1;
    long long cmult_re_2, cmult_im_2;

    long long sum_re, sum_im;
    int udf_re, udf_im;

    cmult_b_coupl(
        h_mat->h11_re, h_mat->h11_im,
        h_mat->h21_re, h_mat->h21_im,
        &cmult_re_1, &cmult_im_1
    );

    cmult_b_coupl(
        h_mat->h12_re, h_mat->h12_im,
        h_mat->h22_re, h_mat->h22_im,
        &cmult_re_2, &cmult_im_2
    );

    sum_re = sum(1, 0, cmult_re_1, cmult_re_2, &udf_re);
    sum_im = sum(1, 0, cmult_im_1, cmult_im_2, &udf_im);

    round(
        sum_re,
        sum_width,
        a_width,
        1,
        a_clip,
        o_a12_re,
        o_sat_a12_re
    );

    round(
        sum_im,
        sum_width,
        a_width,
        1,
        a_clip,
        o_a12_im,
        o_sat_a12_im
    );
}