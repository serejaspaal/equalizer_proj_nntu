#ifndef TYPES_H
#define TYPES_H

typedef struct {
    long long re;
    long long im;
} cmplx;

typedef struct {
    long long a11;
    long long a22;
    long long a12_re;
    long long a12_im;
} a_matrix_t;

typedef struct {
    long long h11_re, h11_im;
    long long h12_re, h12_im;
    long long h21_re, h21_im;
    long long h22_re, h22_im;
} h_matrix_t;

typedef struct {
    long long c11;
    long long c22;
} c_matrix_t;

typedef struct {
    long long m11_re, m11_im;
    long long m12_re, m12_im;
    long long m21_re, m21_im;
    long long m22_re, m22_im;
} m_matrix_t;

typedef struct {
    int sat_m11_re, sat_m11_im;
    int sat_m12_re, sat_m12_im;
    int sat_m21_re, sat_m21_im;
    int sat_m22_re, sat_m22_im;
} m_matrix_sat_t;

typedef struct {
    int sat_a11;
    int sat_a22;
    int sat_a12_re;
    int sat_a12_im;
} a_matrix_sat_t;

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

typedef struct {
    long long w11_re, w11_im;
    long long w12_re, w12_im;
    long long w21_re, w21_im;
    long long w22_re, w22_im;
} w_matrix_t;

typedef struct {
    int sat_w11_re, sat_w11_im;
    int sat_w12_re, sat_w12_im;
    int sat_w21_re, sat_w21_im;
    int sat_w22_re, sat_w22_im;
} w_matrix_sat_t;

#endif
