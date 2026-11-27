#include "a_matrix.h"

void a_matrix(
    const h_matrix_t *h_mat,
    const c_matrix_t *c_mat,
    int h_width,
    int c_width,
    int a_width,
    int point_pos,
    a_matrix_t *o_mat,
    int *o_sat_a11,
    int *o_sat_a22,
    int *o_sat_a12_re,
    int *o_sat_a12_im
)
{
    a_main_diag_input_t main_mat = {
        h_mat->h11_re, h_mat->h11_im,
        h_mat->h12_re, h_mat->h12_im,
        h_mat->h21_re, h_mat->h21_im,
        h_mat->h22_re, h_mat->h22_im,
        c_mat->c11, c_mat->c22
    };

    a_side_diag_input_t side_mat = {
        h_mat->h11_re, h_mat->h11_im,
        h_mat->h12_re, h_mat->h12_im,
        h_mat->h21_re, h_mat->h21_im,
        h_mat->h22_re, h_mat->h22_im
    };

    a_main_diag(
        &main_mat,
        h_width, c_width, a_width, point_pos,
        &o_mat->a11, &o_mat->a22,
        o_sat_a11, o_sat_a22
    );

    a_side_diag(
        &side_mat,
        h_width, a_width,
        &o_mat->a12_re, &o_mat->a12_im,
        o_sat_a12_re, o_sat_a12_im
    );
}