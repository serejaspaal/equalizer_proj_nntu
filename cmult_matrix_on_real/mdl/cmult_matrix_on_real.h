#ifndef CMULT_MATRIX_ON_REAL_H
#define CMULT_MATRIX_ON_REAL_H

#include "../../common/mdl/types.h"

void cmult_matrix_on_real(
    int   DET_WIDTH,
    int   M_WIDTH,
    int   W_WIDTH,
    int   W_CLIP,
    long long det_inv,
    const m_matrix_t *in,
    w_matrix_t *out_w,
    w_matrix_sat_t *out_sat
);

#endif
