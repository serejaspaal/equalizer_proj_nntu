#include "../../common/mdl/types.h"
#include "../../lib/common/mdl/lib.h"

#include "../../a_main_diag/mdl/a_main_diag.h"
#include "../../a_side_diag/mdl/a_side_diag.h"
#include "a_matrix.h"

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
)
{
    a_main_diag(
        h_mat,
        c_mat,
        h_width,
        c_width,
        a_width,
        a_clip,
        point_pos,
        &o_mat->a11,
        &o_mat->a22,
        &o_sat->sat_a11,
        &o_sat->sat_a22
    );

    a_side_diag(
        h_mat,
        h_width,
        a_width,
        a_clip,
        &o_mat->a12_re,
        &o_mat->a12_im,
        &o_sat->sat_a12_re,
        &o_sat->sat_a12_im
    );
}