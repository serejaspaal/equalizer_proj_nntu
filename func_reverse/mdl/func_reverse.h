#ifndef FUNC_REVERSE_H
#define FUNC_REVERSE_H

void linear_intrp(
    long long i_a0,
    long long i_a1,
    long long i_xf,
    int intrp_width,
    long long *o_res
);

void func_reverse(
    int IN_WIDTH,
    int FRAC_WIDTH,
    long long i_x,
    int USE_INTRP,
    int INTRP_WIDTH,
    long long *o_result,
    int *o_inf
);

#endif 