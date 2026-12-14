#ifndef LIB_H
#define LIB_H

long long cmodule(
    long long i_Re,
    long long i_Im
);

void cmult(
    long long x0, long long y0,
    long long x1, long long y1,
    long long *out_re, long long *out_im
);

void cmult_a_real(
    long long a,
    long long x1,
    long long y1,
    long long *out_re,
    long long *out_im
);

void cmult_a_real_b_coupl(
    long long a,
    long long x1,
    long long y1,
    long long *out_re,
    long long *out_im
);

void cmult_b_coupl(
    long long x0, long long y0,
    long long x1, long long y1,
    long long *out_re, long long *out_im
);

void cmult_both_coupl(
    long long x0, long long y0,
    long long x1, long long y1,
    long long *out_re, long long *out_im
);

long long mult(
    long long i_a,
    long long i_b
);

int neg(int a);

void round(
    long long i_data,
    int in_width,
    int out_width,
    int in_signed,
    int clip_width,
    long long *o_data,
    int *o_sat
);

long long sum(int sign, int sub, long long a, long long b, int *udf);

#endif
