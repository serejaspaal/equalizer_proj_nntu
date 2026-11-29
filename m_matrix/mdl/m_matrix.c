void cmult_a_real_b_coupl(long long a, long long x1, long long y1, long long *out_re, long long *out_im);
void cmult_b_coupl(long long x0, long long y0, long long x1, long long y1, long long *out_re, long long *out_im);
void cmult_both_coupl(long long x0, long long y0, long long x1, long long y1, long long *out_re, long long *out_im);
long long sum(int sign, int sub, long long a, long long b, int *udf);
void round(long long i_data, int in_width, int out_width, int in_signed, int clip_width, long long *o_data, int *o_sat);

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

static void top_block_m_matrix(
    long long h1_re, long long h1_im,
    long long h2_re, long long h2_im,
    long long a22,
    long long a12_re, long long a12_im,
    int in_round_width, int m_width, int m_clip,
    long long *m_re, long long *m_im,
    int *sat_re, int *sat_im
) {
    long long cmult1_re, cmult1_im;
    long long cmult2_re, cmult2_im;
    int udf_re, udf_im;

    cmult_a_real_b_coupl(a22, h1_re, h1_im, &cmult1_re, &cmult1_im);
    cmult_b_coupl(a12_re, a12_im, h2_re, h2_im, &cmult2_re, &cmult2_im);

    long long sum_re = sum(1, 1, cmult1_re, cmult2_re, &udf_re);
    long long sum_im = sum(1, 1, cmult1_im, cmult2_im, &udf_im);

    round(sum_re, in_round_width, m_width, 1, m_clip, m_re, sat_re);
    round(sum_im, in_round_width, m_width, 1, m_clip, m_im, sat_im);
}

static void bot_block_m_matrix(
    long long h1_re, long long h1_im,
    long long h2_re, long long h2_im,
    long long a11,
    long long a12_re, long long a12_im,
    int in_round_width, int m_width, int m_clip,
    long long *m_re, long long *m_im,
    int *sat_re, int *sat_im
) {
    long long cmult1_re, cmult1_im;
    long long cmult2_re, cmult2_im;
    int udf_re, udf_im;

    cmult_a_real_b_coupl(a11, h2_re, h2_im, &cmult1_re, &cmult1_im);
    cmult_both_coupl(a12_re, a12_im, h1_re, h1_im, &cmult2_re, &cmult2_im);

    long long sum_re = sum(1, 1, cmult1_re, cmult2_re, &udf_re);
    long long sum_im = sum(1, 1, cmult1_im, cmult2_im, &udf_im);

    round(sum_re, in_round_width, m_width, 1, m_clip, m_re, sat_re);
    round(sum_im, in_round_width, m_width, 1, m_clip, m_im, sat_im);
}

void m_matrix(
    const h_matrix_t *h,
    const a_matrix_t *a,
    int a_width,
    int h_width,
    int m_width,
    int m_clip,
    m_matrix_t *m,
    m_matrix_sat_t *sat
) {
    int in_round_width = a_width + h_width + 2;

    top_block_m_matrix(
        h->h11_re, h->h11_im, h->h12_re, h->h12_im,
        a->a22, a->a12_re, a->a12_im,
        in_round_width, m_width, m_clip,
        &m->m11_re, &m->m11_im, &sat->sat_m11_re, &sat->sat_m11_im
    );

    bot_block_m_matrix(
        h->h11_re, h->h11_im, h->h12_re, h->h12_im,
        a->a11, a->a12_re, a->a12_im,
        in_round_width, m_width, m_clip,
        &m->m21_re, &m->m21_im, &sat->sat_m21_re, &sat->sat_m21_im
    );

    top_block_m_matrix(
        h->h21_re, h->h21_im, h->h22_re, h->h22_im,
        a->a22, a->a12_re, a->a12_im,
        in_round_width, m_width, m_clip,
        &m->m12_re, &m->m12_im, &sat->sat_m12_re, &sat->sat_m12_im
    );

    bot_block_m_matrix(
        h->h21_re, h->h21_im, h->h22_re, h->h22_im,
        a->a11, a->a12_re, a->a12_im,
        in_round_width, m_width, m_clip,
        &m->m22_re, &m->m22_im, &sat->sat_m22_re, &sat->sat_m22_im
    );
}