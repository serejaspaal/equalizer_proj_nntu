#ifndef A_MAIN_DIAG_H
#define A_MAIN_DIAG_H

#include "../../common/mdl/types.h"

void a_main_diag(
    const h_matrix_t *h_mat,
    const c_matrix_t *c_mat,
    int h_width,
    int c_width,
    int a_width,
    int a_clip,
    int point_pos,
    long long *o_a11,
    long long *o_a22,
    int *o_sat_a11,
    int *o_sat_a22
);

#endif