`timescale 1ns / 1ps

module eq_su_mimo_2x2_tb;

    parameter int H_WIDTH             = 16;
    parameter int C_WIDTH             = 16;
    parameter int A_WIDTH             = 16;
    parameter int FRAC_WIDTH          = 8;
    parameter int USE_DSP_VALUE       = 1;
    parameter int USE_INTRP           = 1;
    parameter int INTRP_WIDTH         = 7;
    parameter int DET_WIDTH           = 2*A_WIDTH;
    parameter int DET_INV_WIDTH       = DET_WIDTH + USE_INTRP * INTRP_WIDTH + 1;
    parameter int DET_INV_ROUND_WIDTH = 32;
    parameter int DET_INV_CLIP_WIDTH  = 3;
    parameter int M_WIDTH             = 18;
    parameter int M_CLIP              = 9;
    parameter int W_WIDTH             = 18;
    parameter int W_CLIP              = 15;
    parameter int S_WIDTH             = 16;
    parameter int SR_WIDTH            = W_WIDTH + S_WIDTH + 2;
    parameter int A_LATENCY           = 5;
    parameter int W_LATENCY           = 11;

    logic clk = 1'b0;
    logic rst = 1'b0;
    logic i_stb = 1'b0;

    logic signed [H_WIDTH-1:0]  i_h11_re, i_h11_im;
    logic signed [H_WIDTH-1:0]  i_h12_re, i_h12_im;
    logic signed [H_WIDTH-1:0]  i_h21_re, i_h21_im;
    logic signed [H_WIDTH-1:0]  i_h22_re, i_h22_im;

    logic        [C_WIDTH-1:0]  i_c11, i_c22;

    logic signed [S_WIDTH-1:0]  i_s11_re, i_s11_im;
    logic signed [S_WIDTH-1:0]  i_s21_re, i_s21_im;

    logic                       o_stb;
    logic signed [SR_WIDTH-1:0] o_s11_re, o_s11_im;
    logic signed [SR_WIDTH-1:0] o_s21_re, o_s21_im;

    logic o_sat_s11_re, o_sat_s11_im;
    logic o_sat_s21_re, o_sat_s21_im;

    eq_su_mimo_2x2 #(
        .H_WIDTH             (H_WIDTH),
        .C_WIDTH             (C_WIDTH),
        .A_WIDTH             (A_WIDTH),
        .FRAC_WIDTH          (FRAC_WIDTH),
        .USE_DSP_VALUE       (USE_DSP_VALUE),
        .USE_INTRP           (USE_INTRP),
        .INTRP_WIDTH         (INTRP_WIDTH),
        .DET_WIDTH           (DET_WIDTH),
        .DET_INV_WIDTH       (DET_INV_WIDTH),
        .DET_INV_ROUND_WIDTH (DET_INV_ROUND_WIDTH),
        .DET_INV_CLIP_WIDTH  (DET_INV_CLIP_WIDTH),
        .M_WIDTH             (M_WIDTH),
        .M_CLIP              (M_CLIP),
        .W_WIDTH             (W_WIDTH),
        .W_CLIP              (W_CLIP),
        .S_WIDTH             (S_WIDTH),
        .SR_WIDTH            (SR_WIDTH),
        .A_LATENCY           (A_LATENCY),
        .W_LATENCY           (W_LATENCY)
    ) dut (
        .*
    );

    always #5 clk = ~clk;

    initial begin
        i_h11_re = '0; i_h11_im = '0;
        i_h12_re = '0; i_h12_im = '0;
        i_h21_re = '0; i_h21_im = '0;
        i_h22_re = '0; i_h22_im = '0;
        i_c11    = '0; i_c22    = '0;
        i_s11_re = '0; i_s11_im = '0;
        i_s21_re = '0; i_s21_im = '0;

        rst = 1'b1;
        repeat (5) @(posedge clk);
        rst = 1'b0;
        repeat (2) @(posedge clk);

        // TODO: добавить подачу тестовых данных и проверку выходов

        repeat (30) @(posedge clk);
        $finish;
    end

endmodule