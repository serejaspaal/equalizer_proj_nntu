#ifndef A_SIDE_DIAG_H
#define A_SIDE_DIAG_H

#include "../../common/mdl/types.h"

void a_side_diag(
    const h_matrix_t *h_mat,
    int h_width,
    int a_width,
    int a_clip,
    long long *o_a12_re,
    long long *o_a12_im,
    int *o_sat_a12_re,
    int *o_sat_a12_im
);

#endif