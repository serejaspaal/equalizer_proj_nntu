#ifndef S_RECOVER_H
#define S_RECOVER_H
#include "../../common/mdl/types.h"

void one_block_s_recover(
    long long w1_re,
    long long w1_im,
    long long w2_re,
    long long w2_im,
    long long s1_re,
    long long s1_im,
    long long s2_re,
    long long s2_im,

    int w_width,
    int s_width,
    int sr_width,
    int sr_clip,

    long long *o_s_re,
    long long *o_s_im,
    int *o_sat_re,
    int *o_sat_im
);

void s_recover(
    const w_matrix_t *w,
    const s_vector_t *s,
    int w_width,
    int s_width,
    int sr_width,
    int sr_clip,
    s_vector_t *s_rec,
    s_vector_sat_t *s_rec_sat
);

#endif