#ifndef A_MATRIX_H
#define A_MATRIX_H

#include "../../common/mdl/types.h"

void a_matrix(
    const h_matrix_t *h_mat,
    const c_matrix_t *c_mat,
    int h_width,
    int c_width,
    int a_width,
    int a_clip,
    int point_pos,
    a_matrix_t *o_mat,
    a_matrix_sat_t *o_sat
);

#endif