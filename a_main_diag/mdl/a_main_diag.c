#include "a_main_diag.h"

long long cmodule(long long i_Re, long long i_Im);

long long sum(
    int sign,
    int sub,
    long long a,
    long long b,
    int *udf
);

void round(
    long long i_data,
    int in_width,
    int out_width,
    int in_signed,
    int clip_width,
    long long *o_data,
    int *o_sat
);

void a_main_diag(
    const h_matrix_t *h_mat,
    const c_matrix_t *c_mat,
    int h_width,
    int c_width,
    int a_width,
    int point_pos,
    long long *o_a11,
    long long *o_a22,
    int *o_sat_a11,
    int *o_sat_a22
)
{
    const int cmag_width = 2 * h_width;
    const int s1_width = cmag_width + 1;
    const int c_width_ext = c_width + point_pos;

    const int s2_width =
        (s1_width > c_width_ext) ? s1_width : c_width_ext;

    const int round_in_width = s2_width + 1;

    long long mag_h11;
    long long mag_h12;
    long long mag_h21;
    long long mag_h22;

    long long sum_a11;
    long long sum_a22;

    long long c11_ext;
    long long c22_ext;

    int udf;

    mag_h11 = cmodule(h_mat->h11_re, h_mat->h11_im);
    mag_h12 = cmodule(h_mat->h12_re, h_mat->h12_im);

    mag_h21 = cmodule(h_mat->h21_re, h_mat->h21_im);
    mag_h22 = cmodule(h_mat->h22_re, h_mat->h22_im);

    sum_a11 = sum(0, 0, mag_h11, mag_h12, &udf);
    sum_a22 = sum(0, 0, mag_h21, mag_h22, &udf);

    c11_ext = c_mat->c11 << point_pos;
    c22_ext = c_mat->c22 << point_pos;

    sum_a11 = sum(0, 0, sum_a11, c11_ext, &udf);
    sum_a22 = sum(0, 0, sum_a22, c22_ext, &udf);

    round(
        sum_a11,
        round_in_width,
        a_width,
        0,
        0,
        o_a11,
        o_sat_a11
    );

    round(
        sum_a22,
        round_in_width,
        a_width,
        0,
        0,
        o_a22,
        o_sat_a22
    );
}