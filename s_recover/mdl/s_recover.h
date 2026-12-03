#ifndef S_RECOVER_H
#define S_RECOVER_H

typedef struct {
    long long w11_re, w11_im;
    long long w12_re, w12_im;
    long long w21_re, w21_im;
    long long w22_re, w22_im;
} w_matrix_t;

typedef struct {
    long long s11_re, s11_im;
    long long s21_re, s21_im;
} s_vector_t;

typedef struct {
    int sat_s11_re;
    int sat_s11_im;
    int sat_s21_re;
    int sat_s21_im;
} s_vector_sat_t;

void cmult(
    long long x0, long long y0,
    long long x1, long long y1,
    long long *out_re, long long *out_im
);

long long sum(
    int sign, int sub,
    long long a, long long b,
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