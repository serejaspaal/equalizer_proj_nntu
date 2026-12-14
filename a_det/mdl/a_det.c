#include "../../common/mdl/types.h"
#include "../../lib/common/mdl/lib.h"
#include "a_det.h"

long long a_det(
    const a_matrix_t *mat,
    int a_width,
    int det_width,
    int *o_det_sat,
    int *o_sum_udf
) {
    long long mult_result    = mult(mat->a11, mat->a22);
    long long cmodule_result = cmodule(mat->a12_re, mat->a12_im);
    long long sum_result     = sum(0, 1, mult_result, cmodule_result, o_sum_udf);

    long long sum_result_drop = sum_result & ((1LL << (2 * a_width)) - 1);

    long long det_out = 0;
    round(sum_result_drop, 2 * a_width, det_width, 0, 0, &det_out, o_det_sat);

    return det_out;
}