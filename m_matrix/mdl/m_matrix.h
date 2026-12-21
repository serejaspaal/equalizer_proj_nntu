#ifndef M_MATRIX_H
#define M_MATRIX_H

#include "../../common/mdl/types.h"

void m_matrix(
    const h_matrix_t *h,
    const a_matrix_t *a,
    int a_width,
    int h_width,
    int m_width,
    int m_clip,
    m_matrix_t *m,
    m_matrix_sat_t *sat
);

void top_block_m_matrix(
    long long h1_re, long long h1_im,
    long long h2_re, long long h2_im,
    long long a22,
    long long a12_re, long long a12_im,
    int in_round_width, int m_width, int m_clip,
    long long *m_re, long long *m_im,
    int *sat_re, int *sat_im
);

void bot_block_m_matrix(
    long long h1_re, long long h1_im,
    long long h2_re, long long h2_im,
    long long a11,
    long long a12_re, long long a12_im,
    int in_round_width, int m_width, int m_clip,
    long long *m_re, long long *m_im,
    int *sat_re, int *sat_im
);

#endif
