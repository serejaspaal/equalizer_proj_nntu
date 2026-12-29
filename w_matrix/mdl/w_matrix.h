#ifndef W_MATRIX_H
#define W_MATRIX_H

#include "../../common/mdl/types.h"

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