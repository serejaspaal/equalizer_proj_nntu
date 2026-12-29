`timescale 1ns / 1ps

typedef struct {
    longint signed h11_re;
    longint signed h11_im;
    longint signed h12_re;
    longint signed h12_im;
    longint signed h21_re;
    longint signed h21_im;
    longint signed h22_re;
    longint signed h22_im;
} h_matrix_t;

typedef struct {
    longint signed c11;
    longint signed c22;
} c_matrix_t;

typedef struct {
    longint signed a11;
    longint signed a22;
    longint signed a12_re;
    longint signed a12_im;
} a_matrix_t;

typedef struct {
    int sat_a11;
    int sat_a22;
    int sat_a12_re;
    int sat_a12_im;
} a_matrix_sat_t;

typedef struct {
    real h11_re;
    real h11_im;
    real h12_re;
    real h12_im;
    real h21_re;
    real h21_im;
    real h22_re;
    real h22_im;
} h_double_t;

typedef struct {
    real c11;
    real c22;
} c_double_t;


import "DPI-C" function real set_disp(input int idx);

import "DPI-C" function void a_stimulus(
    output h_double_t h_mat,
    output c_double_t c_mat
);

import "DPI-C" function void a_matrix(
    input h_matrix_t h_mat,
    input c_matrix_t c_mat,
    input int h_width,
    input int c_width,
    input int a_width,
    input int a_clip,
    input int point_pos,
    output a_matrix_t o_mat,
    output a_matrix_sat_t o_sat
);


module a_matrix_tb;

    parameter int H_WIDTH = 16;
    parameter int C_WIDTH = 16;
    parameter int A_WIDTH = 2*H_WIDTH + 2;
    parameter int A_CLIP = 0;
    parameter int POINT_POS = 8;
    parameter int USE_DSP_VALUE = 1;

    parameter int TEST_COUNT = 20;

    logic clk;
    logic rst;
    logic i_stb;
    logic o_stb;

    logic signed [H_WIDTH-1:0] i_h11_re, i_h11_im;
    logic signed [H_WIDTH-1:0] i_h12_re, i_h12_im;
    logic signed [H_WIDTH-1:0] i_h21_re, i_h21_im;
    logic signed [H_WIDTH-1:0] i_h22_re, i_h22_im;

    logic [C_WIDTH-1:0] i_c11, i_c22;

    logic [A_WIDTH-1:0] o_a11, o_a22;
    logic signed [A_WIDTH-1:0] o_a12_re, o_a12_im;

    logic o_sat_a11;
    logic o_sat_a22;
    logic o_sat_a12_re;
    logic o_sat_a12_im;

    localparam real H_SCALE = 2.0 ** POINT_POS;
    localparam real C_SCALE = 2.0 ** POINT_POS;

    longint expected_a11 [0:TEST_COUNT-1];
    longint expected_a22 [0:TEST_COUNT-1];
    longint expected_a12_re [0:TEST_COUNT-1];
    longint expected_a12_im [0:TEST_COUNT-1];

    int expected_sat_a11 [0:TEST_COUNT-1];
    int expected_sat_a22 [0:TEST_COUNT-1];
    int expected_sat_a12_re [0:TEST_COUNT-1];
    int expected_sat_a12_im [0:TEST_COUNT-1];

    int errors = 0;
    int checked = 0;
    int sent = 0;

    h_double_t h_sample;
    c_double_t c_sample;

    h_matrix_t h_mat;
    c_matrix_t c_mat;

    a_matrix_t ref_mat;
    a_matrix_sat_t ref_sat;

    real i_h11_re_fp, i_h11_im_fp, i_h12_re_fp, i_h12_im_fp;
    real i_h21_re_fp, i_h21_im_fp, i_h22_re_fp, i_h22_im_fp;
    real i_c11_fp, i_c22_fp;

    longint signed expected_a11_wave, expected_a22_wave;
    longint signed expected_a12_re_wave, expected_a12_im_wave;
    real o_a11_fp, o_a22_fp, o_a12_re_fp, o_a12_im_fp;
    real expected_a11_fp, expected_a22_fp;
    real expected_a12_re_fp, expected_a12_im_fp;

    always_comb begin
        i_h11_re_fp = real'($signed(i_h11_re)) / 256.0;
        i_h11_im_fp = real'($signed(i_h11_im)) / 256.0;
        i_h12_re_fp = real'($signed(i_h12_re)) / 256.0;
        i_h12_im_fp = real'($signed(i_h12_im)) / 256.0;
        i_h21_re_fp = real'($signed(i_h21_re)) / 256.0;
        i_h21_im_fp = real'($signed(i_h21_im)) / 256.0;
        i_h22_re_fp = real'($signed(i_h22_re)) / 256.0;
        i_h22_im_fp = real'($signed(i_h22_im)) / 256.0;
        i_c11_fp = real'($unsigned(i_c11)) / 256.0;
        i_c22_fp = real'($unsigned(i_c22)) / 256.0;

        o_a11_fp = real'($unsigned(o_a11)) / 65536.0;
        o_a22_fp = real'($unsigned(o_a22)) / 65536.0;
        o_a12_re_fp = real'($signed(o_a12_re)) / 65536.0;
        o_a12_im_fp = real'($signed(o_a12_im)) / 65536.0;

        expected_a11_fp = real'(expected_a11_wave) / 65536.0;
        expected_a22_fp = real'(expected_a22_wave) / 65536.0;
        expected_a12_re_fp = real'(expected_a12_re_wave) / 65536.0;
        expected_a12_im_fp = real'(expected_a12_im_wave) / 65536.0;
    end

    initial clk = 1'b0;
    always #5 clk = ~clk;


    a_matrix #(
        .H_WIDTH(H_WIDTH),
        .C_WIDTH(C_WIDTH),
        .A_WIDTH(A_WIDTH),
        .A_CLIP(A_CLIP),
        .POINT_POS(POINT_POS),
        .USE_DSP_VALUE(USE_DSP_VALUE)
    ) dut (
        .clk(clk),
        .rst(rst),
        .i_stb(i_stb),

        .i_h11_re(i_h11_re),
        .i_h11_im(i_h11_im),
        .i_h12_re(i_h12_re),
        .i_h12_im(i_h12_im),
        .i_h21_re(i_h21_re),
        .i_h21_im(i_h21_im),
        .i_h22_re(i_h22_re),
        .i_h22_im(i_h22_im),

        .i_c11(i_c11),
        .i_c22(i_c22),

        .o_stb(o_stb),

        .o_a11(o_a11),
        .o_a22(o_a22),
        .o_a12_re(o_a12_re),
        .o_a12_im(o_a12_im),

        .o_sat_a11(o_sat_a11),
        .o_sat_a22(o_sat_a22),
        .o_sat_a12_re(o_sat_a12_re),
        .o_sat_a12_im(o_sat_a12_im)
    );


    initial begin

        rst = 1'b1;
        i_stb = 1'b0;

        i_h11_re = '0;
        i_h11_im = '0;
        i_h12_re = '0;
        i_h12_im = '0;
        i_h21_re = '0;
        i_h21_im = '0;
        i_h22_re = '0;
        i_h22_im = '0;

        i_c11 = '0;
        i_c22 = '0;
        expected_a11_wave = 0;
        expected_a22_wave = 0;
        expected_a12_re_wave = 0;
        expected_a12_im_wave = 0;

        repeat (10) @(posedge clk);

        @(negedge clk);
        rst = 1'b0;

        set_disp(4);

        repeat (2) @(negedge clk);


        for (int n = 0; n < TEST_COUNT; n++) begin

            // Генерация вещественных входных данных
            a_stimulus(h_sample, c_sample);

            // Преобразование H из double в fixed-point
            i_h11_re = H_WIDTH'($rtoi(h_sample.h11_re * H_SCALE));
            i_h11_im = H_WIDTH'($rtoi(h_sample.h11_im * H_SCALE));

            i_h12_re = H_WIDTH'($rtoi(h_sample.h12_re * H_SCALE));
            i_h12_im = H_WIDTH'($rtoi(h_sample.h12_im * H_SCALE));

            i_h21_re = H_WIDTH'($rtoi(h_sample.h21_re * H_SCALE));
            i_h21_im = H_WIDTH'($rtoi(h_sample.h21_im * H_SCALE));

            i_h22_re = H_WIDTH'($rtoi(h_sample.h22_re * H_SCALE));
            i_h22_im = H_WIDTH'($rtoi(h_sample.h22_im * H_SCALE));

            // Преобразование C из double в fixed-point
            i_c11 = C_WIDTH'($rtoi(c_sample.c11 * C_SCALE));
            i_c22 = C_WIDTH'($rtoi(c_sample.c22 * C_SCALE));


            // Формирование структуры H для DPI-C
            h_mat.h11_re = $signed(i_h11_re);
            h_mat.h11_im = $signed(i_h11_im);

            h_mat.h12_re = $signed(i_h12_re);
            h_mat.h12_im = $signed(i_h12_im);

            h_mat.h21_re = $signed(i_h21_re);
            h_mat.h21_im = $signed(i_h21_im);

            h_mat.h22_re = $signed(i_h22_re);
            h_mat.h22_im = $signed(i_h22_im);


            // Формирование структуры C для DPI-C
            c_mat.c11 = i_c11;
            c_mat.c22 = i_c22;


            // Расчёт эталонных значений в C
            a_matrix(
                h_mat,
                c_mat,
                H_WIDTH,
                C_WIDTH,
                A_WIDTH,
                A_CLIP,
                POINT_POS,
                ref_mat,
                ref_sat
            );


            // Сохранение эталонных значений
            expected_a11[sent] = ref_mat.a11;
            expected_a22[sent] = ref_mat.a22;

            expected_a12_re[sent] = ref_mat.a12_re;
            expected_a12_im[sent] = ref_mat.a12_im;

            expected_sat_a11[sent] = ref_sat.sat_a11;
            expected_sat_a22[sent] = ref_sat.sat_a22;

            expected_sat_a12_re[sent] = ref_sat.sat_a12_re;
            expected_sat_a12_im[sent] = ref_sat.sat_a12_im;


            // Передача входных данных в RTL
            i_stb = 1'b1;
            sent++;

            @(negedge clk);

        end


        i_stb = 1'b0;

        repeat (20) @(negedge clk);

        #2;


        if (checked != sent) begin
            errors++;

            $error(
                "Test count mismatch: sent=%0d checked=%0d",
                sent,
                checked
            );
        end


        if (errors == 0) begin

            $display(
                "ALL TESTS PASSED: sent=%0d checked=%0d errors=%0d",
                sent,
                checked,
                errors
            );

        end else begin

            $display(
                "TEST FAILED: sent=%0d checked=%0d errors=%0d",
                sent,
                checked,
                errors
            );

            $fatal(1, "a_matrix RTL does not match DPI-C model");

        end

        $finish;

    end


    always @(negedge clk) begin

        if (!rst && o_stb) begin

            checked++;

            expected_a11_wave = expected_a11[checked-1];
            expected_a22_wave = expected_a22[checked-1];
            expected_a12_re_wave = expected_a12_re[checked-1];
            expected_a12_im_wave = expected_a12_im[checked-1];

            if (o_a11 !== A_WIDTH'(expected_a11[checked-1]) ||
                o_sat_a11 !== expected_sat_a11[checked-1][0]) begin

                errors++;

                $error(
                    "a11 mismatch: RTL=%h/%b C=%h/%b",
                    o_a11,
                    o_sat_a11,
                    expected_a11[checked-1][A_WIDTH-1:0],
                    expected_sat_a11[checked-1][0]
                );

            end


            if (o_a22 !== A_WIDTH'(expected_a22[checked-1]) ||
                o_sat_a22 !== expected_sat_a22[checked-1][0]) begin

                errors++;

                $error(
                    "a22 mismatch: RTL=%h/%b C=%h/%b",
                    o_a22,
                    o_sat_a22,
                    expected_a22[checked-1][A_WIDTH-1:0],
                    expected_sat_a22[checked-1][0]
                );

            end


            if ($signed(o_a12_re) !== expected_a12_re[checked-1] ||
                o_sat_a12_re !== expected_sat_a12_re[checked-1][0]) begin

                errors++;

                $error(
                    "a12_re mismatch: RTL=%h/%b C=%h/%b",
                    o_a12_re,
                    o_sat_a12_re,
                    expected_a12_re[checked-1][A_WIDTH-1:0],
                    expected_sat_a12_re[checked-1][0]
                );

            end


            if ($signed(o_a12_im) !== expected_a12_im[checked-1] ||
                o_sat_a12_im !== expected_sat_a12_im[checked-1][0]) begin

                errors++;

                $error(
                    "a12_im mismatch: RTL=%h/%b C=%h/%b",
                    o_a12_im,
                    o_sat_a12_im,
                    expected_a12_im[checked-1][A_WIDTH-1:0],
                    expected_sat_a12_im[checked-1][0]
                );

            end


            if (o_a11 === A_WIDTH'(expected_a11[checked-1]) &&
                o_sat_a11 === expected_sat_a11[checked-1][0] &&

                o_a22 === A_WIDTH'(expected_a22[checked-1]) &&
                o_sat_a22 === expected_sat_a22[checked-1][0] &&

                $signed(o_a12_re) === expected_a12_re[checked-1] &&
                o_sat_a12_re === expected_sat_a12_re[checked-1][0] &&

                $signed(o_a12_im) === expected_a12_im[checked-1] &&
                o_sat_a12_im === expected_sat_a12_im[checked-1][0]) begin

                $display(
                    "PASS #%0d: a11=%h sat=%b; a22=%h sat=%b; a12_re=%h sat=%b; a12_im=%h sat=%b",
                    checked,
                    o_a11,
                    o_sat_a11,
                    o_a22,
                    o_sat_a22,
                    o_a12_re,
                    o_sat_a12_re,
                    o_a12_im,
                    o_sat_a12_im
                );

            end

        end

    end

endmodule