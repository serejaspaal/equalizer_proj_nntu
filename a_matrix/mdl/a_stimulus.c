#include <stdlib.h>
#include <math.h>

#include "a_stimulus.h"

#define PI 3.14159265358979323846

static const double disp_levels[8] = {
    100.0,
    10.0,
    1.0,
    0.1,
    0.01,
    0.001,
    0.0001,
    0.00001
};

static double g_disp = 1.0;

static double gauss(double sigma)
{
    double u1 = (rand() + 1.0) / ((double)RAND_MAX + 2.0);
    double u2 = (rand() + 1.0) / ((double)RAND_MAX + 2.0);

    return sigma * sqrt(-2.0 * log(u1)) * cos(2.0 * PI * u2);
}

static void cplx(double *re, double *im)
{
    *re = gauss(sqrt(0.5));
    *im = gauss(sqrt(0.5));
}

double set_disp(int idx)
{
    if (idx < 0) {
        idx = 0;
    }

    if (idx > 7) {
        idx = 7;
    }

    g_disp = disp_levels[idx];

    return g_disp;
}

void a_stimulus(
    h_double_t *h_mat,
    c_double_t *c_mat
)
{
    cplx(&h_mat->h11_re, &h_mat->h11_im);
    cplx(&h_mat->h12_re, &h_mat->h12_im);
    cplx(&h_mat->h21_re, &h_mat->h21_im);
    cplx(&h_mat->h22_re, &h_mat->h22_im);

    /* C = disp * I */
    c_mat->c11 = g_disp;
    c_mat->c22 = g_disp;
}