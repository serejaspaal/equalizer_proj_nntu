#ifndef A_MATRIX_H
#define A_MATRIX_H

typedef struct {
    long long h11_re;
    long long h11_im;
    long long h12_re;
    long long h12_im;
    long long h21_re;
    long long h21_im;
    long long h22_re;
    long long h22_im;
} h_matrix_t;

typedef struct {
    long long c11;
    long long c22;
} c_matrix_t;

typedef struct {
    long long a11;
    long long a22;
    long long a12_re;
    long long a12_im;
} a_matrix_t;

typedef struct {
    int sat_a11;
    int sat_a22;
    int sat_a12_re;
    int sat_a12_im;
} a_matrix_sat_t;

void a_matrix(
    const h_matrix_t *h_mat,
    const c_matrix_t *c_mat,
    int h_width,
    int c_width,
    int a_width,
    int point_pos,
    a_matrix_t *o_mat,
    a_matrix_sat_t *o_sat
);

#endif