#ifndef A_STIMULUS_H
#define A_STIMULUS_H

typedef struct {
    double h11_re;
    double h11_im;
    double h12_re;
    double h12_im;
    double h21_re;
    double h21_im;
    double h22_re;
    double h22_im;
} h_double_t;

typedef struct {
    double c11;
    double c22;
} c_double_t;

double set_disp(int idx);

void a_stimulus(
    h_double_t *h_mat,
    c_double_t *c_mat
);

#endif