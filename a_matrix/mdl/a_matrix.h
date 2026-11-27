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
    long long h11_re;
    long long h11_im;
    long long h12_re;
    long long h12_im;
    long long h21_re;
    long long h21_im;
    long long h22_re;
    long long h22_im;
    long long c11;
    long long c22;
} a_main_diag_input_t;

typedef struct {
    long long h11_re;
    long long h11_im;
    long long h12_re;
    long long h12_im;
    long long h21_re;
    long long h21_im;
    long long h22_re;
    long long h22_im;
} a_side_diag_input_t;

long long cmodule(long long i_Re, long long i_Im);

long long sum(
    int sign,
    int sub,
    long long a,
    long long b,
    int *udf
);

void round(
    long long i_data,
    int in_width,
    int out_width,
    int in_signed,
    int clip_width,
    long long *o_data,
    int *o_sat
);

void cmult_b_coupl(
    long long x0, long long y0,
    long long x1, long long y1,
    long long *out_re, long long *out_im
);

void a_main_diag(
    const a_main_diag_input_t *mat,
    int h_width,
    int c_width,
    int a_width,
    int point_pos,
    long long *o_a11,
    long long *o_a22,
    int *o_sat_a11,
    int *o_sat_a22
);

void a_side_diag(
    const a_side_diag_input_t *mat,
    int h_width,
    int a_width,
    long long *o_a12_re,
    long long *o_a12_im,
    int *o_sat_a12_re,
    int *o_sat_a12_im
);

void a_matrix(
    const h_matrix_t *h_mat,
    const c_matrix_t *c_mat,
    int h_width,
    int c_width,
    int a_width,
    int point_pos,
    a_matrix_t *o_mat,
    int *o_sat_a11,
    int *o_sat_a22,
    int *o_sat_a12_re,
    int *o_sat_a12_im
);

#endif