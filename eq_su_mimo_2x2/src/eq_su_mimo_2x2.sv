`timescale 1ns / 1ps

module eq_su_mimo_2x2 #(
    parameter int H_WIDTH             = 16,
    parameter int C_WIDTH             = 16,
    parameter int A_WIDTH             = 16,
    parameter int FRAC_WIDTH          = 8,
    parameter int USE_DSP_VALUE       = 1,
    parameter int USE_INTRP           = 1,
    parameter int INTRP_WIDTH         = 7,
    parameter int DET_WIDTH           = 2*A_WIDTH,
    parameter int DET_INV_WIDTH       = DET_WIDTH + USE_INTRP * INTRP_WIDTH + 1,
    parameter int DET_INV_ROUND_WIDTH = 32,
    parameter int DET_INV_CLIP_WIDTH  = 3,
    parameter int M_WIDTH             = 18,
    parameter int M_CLIP              = 9,
    parameter int W_WIDTH             = 18,
    parameter int W_CLIP              = 15,
    parameter int S_WIDTH             = 16,
    parameter int SR_WIDTH            = W_WIDTH + S_WIDTH + 2
)(
    input  logic clk,
    input  logic rst,
    input  logic i_stb,

    // Матрица канала H (2x2)
    input  logic signed [H_WIDTH-1:0] i_h11_re, i_h11_im,
    input  logic signed [H_WIDTH-1:0] i_h12_re, i_h12_im,
    input  logic signed [H_WIDTH-1:0] i_h21_re, i_h21_im,
    input  logic signed [H_WIDTH-1:0] i_h22_re, i_h22_im,

    // Матрица корреляции шумов C (главная диагональ)
    input  logic        [C_WIDTH-1:0] i_c11, i_c22,

    // Вектор принятых отсчётов сигнала S (2x1)
    input  logic signed [S_WIDTH-1:0] i_s11_re, i_s11_im,
    input  logic signed [S_WIDTH-1:0] i_s21_re, i_s21_im,

    // Выход: вектор восстановленных отсчётов S_hat (2x1)
    output logic                       o_stb,
    output logic signed [SR_WIDTH-1:0] o_s11_re, o_s11_im,
    output logic signed [SR_WIDTH-1:0] o_s21_re, o_s21_im,

    output logic o_sat_s11_re, o_sat_s11_im,
    output logic o_sat_s21_re, o_sat_s21_im
);

    localparam int A_LATENCY = 5;
    localparam int W_LATENCY = 11;

    // ---------------------------------------------------------
    // 1. Вычисление вспомогательной матрицы A = H^H * H + C
    // ---------------------------------------------------------
    logic                      a_stb;
    logic        [A_WIDTH-1:0] a11, a22;
    logic signed [A_WIDTH-1:0] a12_re, a12_im;
    logic                      sat_a11, sat_a22, sat_a12_re, sat_a12_im;

    a_matrix #(
        .H_WIDTH       (H_WIDTH),
        .C_WIDTH       (C_WIDTH),
        .A_WIDTH       (A_WIDTH),
        .POINT_POS     (FRAC_WIDTH),
        .USE_DSP_VALUE (USE_DSP_VALUE)
    ) inst_a_matrix (
        .clk          (clk),
        .rst          (rst),
        .i_stb        (i_stb),

        .i_h11_re     (i_h11_re), .i_h11_im (i_h11_im),
        .i_h12_re     (i_h12_re), .i_h12_im (i_h12_im),
        .i_h21_re     (i_h21_re), .i_h21_im (i_h21_im),
        .i_h22_re     (i_h22_re), .i_h22_im (i_h22_im),

        .i_c11        (i_c11),    .i_c22    (i_c22),

        .o_stb        (a_stb),
        .o_a11        (a11),      .o_a22    (a22),
        .o_a12_re     (a12_re),   .o_a12_im (a12_im),

        .o_sat_a11    (sat_a11),  .o_sat_a22 (sat_a22),
        .o_sat_a12_re (sat_a12_re), .o_sat_a12_im (sat_a12_im)
    );

    // Выравнивание матрицы H под латентность a_matrix
    logic [8*H_WIDTH-1:0] h_bus_in, h_bus_dly;
    logic signed [H_WIDTH-1:0] h11_re_d, h11_im_d;
    logic signed [H_WIDTH-1:0] h12_re_d, h12_im_d;
    logic signed [H_WIDTH-1:0] h21_re_d, h21_im_d;
    logic signed [H_WIDTH-1:0] h22_re_d, h22_im_d;

    assign h_bus_in = {
        i_h11_re, i_h11_im, i_h12_re, i_h12_im,
        i_h21_re, i_h21_im, i_h22_re, i_h22_im
    };

    dline #(
        .DATA_WIDTH (8 * H_WIDTH),
        .DELAY      (A_LATENCY)
    ) inst_dline_h (
        .i_clk  (clk),
        .i_data (h_bus_in),
        .o_data (h_bus_dly)
    );

    assign {
        h11_re_d, h11_im_d, h12_re_d, h12_im_d,
        h21_re_d, h21_im_d, h22_re_d, h22_im_d
    } = h_bus_dly;

    // ---------------------------------------------------------
    // 2. Вычисление матрицы весов эквалайзера W = A^-1 * H^H
    // ---------------------------------------------------------
    logic                      w_stb;
    logic signed [W_WIDTH-1:0] w11_re, w11_im;
    logic signed [W_WIDTH-1:0] w12_re, w12_im;
    logic signed [W_WIDTH-1:0] w21_re, w21_im;
    logic signed [W_WIDTH-1:0] w22_re, w22_im;

    logic sat_w11_re, sat_w11_im, sat_w12_re, sat_w12_im;
    logic sat_w21_re, sat_w21_im, sat_w22_re, sat_w22_im;

    w_matrix #(
        .A_WIDTH             (A_WIDTH),
        .H_WIDTH             (H_WIDTH),
        .DET_WIDTH           (DET_WIDTH),
        .FRAC_WIDTH          (FRAC_WIDTH),
        .USE_DSP_VALUE       (USE_DSP_VALUE),
        .USE_INTRP           (USE_INTRP),
        .INTRP_WIDTH         (INTRP_WIDTH),
        .DET_INV_WIDTH       (DET_INV_WIDTH),
        .DET_INV_ROUND_WIDTH (DET_INV_ROUND_WIDTH),
        .DET_INV_CLIP_WIDTH  (DET_INV_CLIP_WIDTH),
        .M_CLIP              (M_CLIP),
        .M_WIDTH             (M_WIDTH),
        .W_WIDTH             (W_WIDTH),
        .W_CLIP              (W_CLIP)
    ) inst_w_matrix (
        .clk             (clk),
        .rst             (rst),
        .i_stb           (a_stb),

        .i_h11_re        (h11_re_d), .i_h11_im (h11_im_d),
        .i_h12_re        (h12_re_d), .i_h12_im (h12_im_d),
        .i_h21_re        (h21_re_d), .i_h21_im (h21_im_d),
        .i_h22_re        (h22_re_d), .i_h22_im (h22_im_d),

        .i_a11           (a11),      .i_a22    (a22),
        .i_a12_re        (a12_re),   .i_a12_im (a12_im),

        .o_stb           (w_stb),

        .o_w11_re        (w11_re),   .o_w11_im (w11_im),
        .o_w12_re        (w12_re),   .o_w12_im (w12_im),
        .o_w21_re        (w21_re),   .o_w21_im (w21_im),
        .o_w22_re        (w22_re),   .o_w22_im (w22_im),

        .o_sat_w11_re    (sat_w11_re), .o_sat_w11_im (sat_w11_im),
        .o_sat_w12_re    (sat_w12_re), .o_sat_w12_im (sat_w12_im),
        .o_sat_w21_re    (sat_w21_re), .o_sat_w21_im (sat_w21_im),
        .o_sat_w22_re    (sat_w22_re), .o_sat_w22_im (sat_w22_im),

        // Отладочные порты w_matrix
        .o_det_a         (),
        .o_det_sat       (),
        .o_det_udf       (),
        .o_det_inv       (),
        .o_det_inv_inf   (),
        .o_det_inv_round (),
        .o_sat_det_inv   (),
        .o_m11_re        (), .o_m11_im (),
        .o_m12_re        (), .o_m12_im (),
        .o_m21_re        (), .o_m21_im (),
        .o_m22_re        (), .o_m22_im (),
        .o_sat_m11_re    (), .o_sat_m11_im (),
        .o_sat_m12_re    (), .o_sat_m12_im (),
        .o_sat_m21_re    (), .o_sat_m21_im (),
        .o_sat_m22_re    (), .o_sat_m22_im ()
    );

    // Выравнивание вектора S под суммарную латентность a_matrix + w_matrix
    logic [4*S_WIDTH-1:0] s_bus_in, s_bus_dly;
    logic signed [S_WIDTH-1:0] s11_re_d, s11_im_d;
    logic signed [S_WIDTH-1:0] s21_re_d, s21_im_d;

    assign s_bus_in = {i_s11_re, i_s11_im, i_s21_re, i_s21_im};

    dline #(
        .DATA_WIDTH (4 * S_WIDTH),
        .DELAY      (A_LATENCY + W_LATENCY)
    ) inst_dline_s (
        .i_clk  (clk),
        .i_data (s_bus_in),
        .o_data (s_bus_dly)
    );

    assign {s11_re_d, s11_im_d, s21_re_d, s21_im_d} = s_bus_dly;

    // ---------------------------------------------------------
    // 3. Восстановление вектора отсчётов S_hat = W * S
    // ---------------------------------------------------------
    s_recover #(
        .W_WIDTH       (W_WIDTH),
        .S_WIDTH       (S_WIDTH),
        .SR_WIDTH      (SR_WIDTH),
        .USE_DSP_VALUE (USE_DSP_VALUE)
    ) inst_s_recover (
        .clk          (clk),
        .rst          (rst),
        .i_stb        (w_stb),

        .i_w11_re     (w11_re),   .i_w11_im (w11_im),
        .i_w12_re     (w12_re),   .i_w12_im (w12_im),
        .i_w21_re     (w21_re),   .i_w21_im (w21_im),
        .i_w22_re     (w22_re),   .i_w22_im (w22_im),

        .i_s11_re     (s11_re_d), .i_s11_im (s11_im_d),
        .i_s21_re     (s21_re_d), .i_s21_im (s21_im_d),

        .o_s11_re     (o_s11_re), .o_s11_im (o_s11_im),
        .o_sat_s11_re (o_sat_s11_re), .o_sat_s11_im (o_sat_s11_im),

        .o_s21_re     (o_s21_re), .o_s21_im (o_s21_im),
        .o_sat_s21_re (o_sat_s21_re), .o_sat_s21_im (o_sat_s21_im),

        .o_stb        (o_stb)
    );

endmodule