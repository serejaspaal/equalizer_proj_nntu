`timescale 1ns / 1ps

module w_matrix_tb;
    parameter int A_WIDTH             = 16;
    parameter int H_WIDTH             = 16;
    parameter int DET_WIDTH           = 2*A_WIDTH;
    parameter int FRAC_WIDTH          = 8;
    parameter int USE_DSP_VALUE       = 1;
    parameter int USE_INTRP           = 1;
    parameter int INTRP_WIDTH         = 7;
    parameter int DET_INV_WIDTH       = DET_WIDTH + USE_INTRP * INTRP_WIDTH + 1;
    parameter int DET_INV_ROUND_WIDTH = 32;
    parameter int DET_INV_CLIP_WIDTH  = 3;
    parameter int M_WIDTH             = 18;
    parameter int M_CLIP              = 9;
    parameter int W_WIDTH             = 18;
    parameter int W_CLIP              = 15;

    typedef struct {
        longint a11;
        longint a22;
        longint a12_re;
        longint a12_im;
    } a_matrix_t;

    typedef struct {
        longint h11_re, h11_im;
        longint h12_re, h12_im;
        longint h21_re, h21_im;
        longint h22_re, h22_im;
    } h_matrix_t;

    typedef struct {
        longint w11_re, w11_im;
        longint w12_re, w12_im;
        longint w21_re, w21_im;
        longint w22_re, w22_im;
    } w_matrix_t;

    typedef struct {
        longint sat_w11_re, sat_w11_im;
        longint sat_w12_re, sat_w12_im;
        longint sat_w21_re, sat_w21_im;
        longint sat_w22_re, sat_w22_im;
    } w_matrix_sat_t;

    import "DPI-C" function void w_matrix(
        input  h_matrix_t     h,
        input  a_matrix_t     a,
        input  int            a_width,
        input  int            h_width,
        input  int            det_width,
        input  int            frac_width,
        input  int            use_intrp,
        input  int            intrp_width,
        input  int            det_inv_width,
        input  int            det_inv_round_width,
        input  int            det_inv_clip_width,
        input  int            m_width,
        input  int            m_clip,
        input  int            w_width,
        input  int            w_clip,
        output w_matrix_t     w,
        output w_matrix_sat_t sat
    );

    logic clk = 0;
    logic rst = 0;

    logic i_stb = 0;
    logic o_stb;

    logic signed [H_WIDTH-1:0] i_h11_re, i_h11_im;
    logic signed [H_WIDTH-1:0] i_h12_re, i_h12_im;
    logic signed [H_WIDTH-1:0] i_h21_re, i_h21_im;
    logic signed [H_WIDTH-1:0] i_h22_re, i_h22_im;
    logic        [A_WIDTH-1:0] i_a11, i_a22;
    logic signed [A_WIDTH-1:0] i_a12_re, i_a12_im;

    logic signed [W_WIDTH-1:0] o_w11_re, o_w11_im;
    logic signed [W_WIDTH-1:0] o_w12_re, o_w12_im;
    logic signed [W_WIDTH-1:0] o_w21_re, o_w21_im;
    logic signed [W_WIDTH-1:0] o_w22_re, o_w22_im;

    logic o_sat_w11_re, o_sat_w11_im;
    logic o_sat_w12_re, o_sat_w12_im;
    logic o_sat_w21_re, o_sat_w21_im;
    logic o_sat_w22_re, o_sat_w22_im;

    logic [DET_WIDTH-1:0] o_det_a;
    logic o_det_sat;
    logic o_det_udf;

    logic signed [M_WIDTH-1:0] o_m11_re, o_m11_im;
    logic signed [M_WIDTH-1:0] o_m12_re, o_m12_im;
    logic signed [M_WIDTH-1:0] o_m21_re, o_m21_im;
    logic signed [M_WIDTH-1:0] o_m22_re, o_m22_im;
    logic o_sat_m11_re, o_sat_m11_im;
    logic o_sat_m12_re, o_sat_m12_im;
    logic o_sat_m21_re, o_sat_m21_im;
    logic o_sat_m22_re, o_sat_m22_im;

    logic [DET_INV_WIDTH-1:0]       o_det_inv;
    logic                           o_det_inv_inf;
    logic [DET_INV_ROUND_WIDTH-1:0] o_det_inv_round;
    logic                           o_sat_det_inv;

    logic signed [A_WIDTH+W_WIDTH+1:0] o_e11_re, o_e11_im;
    logic signed [A_WIDTH+W_WIDTH+1:0] o_e12_re, o_e12_im;
    logic signed [A_WIDTH+W_WIDTH+1:0] o_e21_re, o_e21_im;
    logic signed [A_WIDTH+W_WIDTH+1:0] o_e22_re, o_e22_im;

    logic o_sat11_re, o_sat11_im, o_sat12_re, o_sat12_im;
    logic o_sat21_re, o_sat21_im, o_sat22_re, o_sat22_im;
    logic o_udf11_re, o_udf11_im, o_udf12_re, o_udf12_im;
    logic o_udf21_re, o_udf21_im, o_udf22_re, o_udf22_im;

    real i_a11_fxp, i_a22_fxp, i_a12_re_fxp, i_a12_im_fxp;
    real det_a_fxp, det_inv_fxp, det_inv_round_fxp;
    real h11_re_fxp, h11_im_fxp, h12_re_fxp, h12_im_fxp;
    real h21_re_fxp, h21_im_fxp, h22_re_fxp, h22_im_fxp;
    real m11_re_fxp, m11_im_fxp, m12_re_fxp, m12_im_fxp;
    real m21_re_fxp, m21_im_fxp, m22_re_fxp, m22_im_fxp;
    real w11_re_fxp, w11_im_fxp, w12_re_fxp, w12_im_fxp;
    real w21_re_fxp, w21_im_fxp, w22_re_fxp, w22_im_fxp;
    real e11_re_fxp, e11_im_fxp, e12_re_fxp, e12_im_fxp;
    real e21_re_fxp, e21_im_fxp, e22_re_fxp, e22_im_fxp;

    logic signed [A_WIDTH:0] i_a11_re_signed, i_a11_im_signed;
    logic signed [A_WIDTH:0] i_a12_re_signed, i_a12_im_signed;
    logic signed [A_WIDTH:0] i_a21_re_signed, i_a21_im_signed;
    logic signed [A_WIDTH:0] i_a22_re_signed, i_a22_im_signed;
    logic signed [W_WIDTH-1:0] i_w11_re_sync, i_w11_im_sync;
    logic signed [W_WIDTH-1:0] i_w12_re_sync, i_w12_im_sync;
    logic signed [W_WIDTH-1:0] i_w21_re_sync, i_w21_im_sync;
    logic signed [W_WIDTH-1:0] i_w22_re_sync, i_w22_im_sync;

    w_matrix #(
        .A_WIDTH             ( A_WIDTH ),
        .H_WIDTH             ( H_WIDTH ),
        .DET_WIDTH           ( DET_WIDTH ),
        .DET_INV_WIDTH       ( DET_INV_WIDTH ),
        .DET_INV_ROUND_WIDTH ( DET_INV_ROUND_WIDTH ),
        .DET_INV_CLIP_WIDTH  ( DET_INV_CLIP_WIDTH ),
        .M_WIDTH             ( M_WIDTH ),
        .M_CLIP              ( M_CLIP ),
        .FRAC_WIDTH          ( FRAC_WIDTH ),
        .W_WIDTH             ( W_WIDTH ),
        .USE_DSP_VALUE       ( USE_DSP_VALUE ),
        .USE_INTRP           ( USE_INTRP ),
        .INTRP_WIDTH         ( INTRP_WIDTH ),
        .W_CLIP              ( W_CLIP )
    ) dut (
        .*
    );

    matrix_mult #(
        .W_WIDTH      (W_WIDTH),
        .S_WIDTH      (A_WIDTH+1),
        .F_WIDTH      (W_WIDTH+2+A_WIDTH),
        .FRAC_WIDTH   (FRAC_WIDTH),
        .USE_DSP_VALUE(USE_DSP_VALUE)
    ) inst_matrix_mult (
        .clk       (clk),
        .rst       (rst),
        .i_w11_re  (i_w11_re_sync), .i_w11_im  (i_w11_im_sync),
        .i_w12_re  (i_w12_re_sync), .i_w12_im  (i_w12_im_sync),
        .i_w21_re  (i_w21_re_sync), .i_w21_im  (i_w21_im_sync),
        .i_w22_re  (i_w22_re_sync), .i_w22_im  (i_w22_im_sync),
        .i_s11_re  (i_a11_re_signed), .i_s11_im  (i_a11_im_signed),
        .i_s12_re  (i_a12_re_signed), .i_s12_im  (i_a12_im_signed),
        .i_s21_re  (i_a21_re_signed), .i_s21_im  (i_a21_im_signed),
        .i_s22_re  (i_a22_re_signed), .i_s22_im  (i_a22_im_signed),
        .o_f11_re  (o_e11_re), .o_f11_im  (o_e11_im),
        .o_f12_re  (o_e12_re), .o_f12_im  (o_e12_im),
        .o_f21_re  (o_e21_re), .o_f21_im  (o_e21_im),
        .o_f22_re  (o_e22_re), .o_f22_im  (o_e22_im),
        .o_sat11_re(o_sat11_re), .o_sat11_im(o_sat11_im),
        .o_sat12_re(o_sat12_re), .o_sat12_im(o_sat12_im),
        .o_sat21_re(o_sat21_re), .o_sat21_im(o_sat21_im),
        .o_sat22_re(o_sat22_re), .o_sat22_im(o_sat22_im),
        .o_udf11_re(o_udf11_re), .o_udf11_im(o_udf11_im),
        .o_udf12_re(o_udf12_re), .o_udf12_im(o_udf12_im),
        .o_udf21_re(o_udf21_re), .o_udf21_im(o_udf21_im),
        .o_udf22_re(o_udf22_re), .o_udf22_im(o_udf22_im)
    );

    always #5 clk = ~clk;

    always @* begin
        i_a11_fxp    = $unsigned(i_a11) * (2.0 ** (-FRAC_WIDTH));
        i_a22_fxp    = $unsigned(i_a22) * (2.0 ** (-FRAC_WIDTH));
        i_a12_re_fxp = $signed(i_a12_re) * (2.0 ** (-FRAC_WIDTH));
        i_a12_im_fxp = $signed(i_a12_im) * (2.0 ** (-FRAC_WIDTH));

        det_a_fxp         = $unsigned(o_det_a) * (2.0 ** (-2*FRAC_WIDTH));
        det_inv_fxp       = $unsigned(o_det_inv) * (2.0 ** (-2*FRAC_WIDTH-INTRP_WIDTH));
        det_inv_round_fxp = $unsigned(o_det_inv_round) * (2.0 ** (-2*FRAC_WIDTH-INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH));

        h11_re_fxp = $signed(i_h11_re) * (2.0 ** (-FRAC_WIDTH));
        h11_im_fxp = $signed(i_h11_im) * (2.0 ** (-FRAC_WIDTH));
        h12_re_fxp = $signed(i_h12_re) * (2.0 ** (-FRAC_WIDTH));
        h12_im_fxp = $signed(i_h12_im) * (2.0 ** (-FRAC_WIDTH));
        h21_re_fxp = $signed(i_h21_re) * (2.0 ** (-FRAC_WIDTH));
        h21_im_fxp = $signed(i_h21_im) * (2.0 ** (-FRAC_WIDTH));
        h22_re_fxp = $signed(i_h22_re) * (2.0 ** (-FRAC_WIDTH));
        h22_im_fxp = $signed(i_h22_im) * (2.0 ** (-FRAC_WIDTH));

        m11_re_fxp = $signed(o_m11_re) * (2.0 ** (-FRAC_WIDTH-1));
        m11_im_fxp = $signed(o_m11_im) * (2.0 ** (-FRAC_WIDTH-1));
        m12_re_fxp = $signed(o_m12_re) * (2.0 ** (-FRAC_WIDTH-1));
        m12_im_fxp = $signed(o_m12_im) * (2.0 ** (-FRAC_WIDTH-1));
        m21_re_fxp = $signed(o_m21_re) * (2.0 ** (-FRAC_WIDTH-1));
        m21_im_fxp = $signed(o_m21_im) * (2.0 ** (-FRAC_WIDTH-1));
        m22_re_fxp = $signed(o_m22_re) * (2.0 ** (-FRAC_WIDTH-1));
        m22_im_fxp = $signed(o_m22_im) * (2.0 ** (-FRAC_WIDTH-1));

        w11_re_fxp = $signed(o_w11_re) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w11_im_fxp = $signed(o_w11_im) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w12_re_fxp = $signed(o_w12_re) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w12_im_fxp = $signed(o_w12_im) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w21_re_fxp = $signed(o_w21_re) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w21_im_fxp = $signed(o_w21_im) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w22_re_fxp = $signed(o_w22_re) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));
        w22_im_fxp = $signed(o_w22_im) * (2.0 ** (-2*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+13));

        e11_re_fxp = $signed(o_e11_re) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e11_im_fxp = $signed(o_e11_im) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e12_re_fxp = $signed(o_e12_re) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e12_im_fxp = $signed(o_e12_im) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e21_re_fxp = $signed(o_e21_re) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e21_im_fxp = $signed(o_e21_im) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e22_re_fxp = $signed(o_e22_re) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
        e22_im_fxp = $signed(o_e22_im) * (2.0 ** (-5*FRAC_WIDTH-USE_INTRP*INTRP_WIDTH+DET_INV_WIDTH-DET_INV_ROUND_WIDTH-DET_INV_CLIP_WIDTH+25));
    end

    localparam int NUM_TESTS = 16;
    h_matrix_t     tests_h[NUM_TESTS];
    a_matrix_t     tests_a[NUM_TESTS];
    w_matrix_t     c_exp_w[NUM_TESTS];
    w_matrix_sat_t c_exp_sat[NUM_TESTS];

    typedef struct {
        logic signed [W_WIDTH-1:0] w11_re, w11_im;
        logic signed [W_WIDTH-1:0] w12_re, w12_im;
        logic signed [W_WIDTH-1:0] w21_re, w21_im;
        logic signed [W_WIDTH-1:0] w22_re, w22_im;
        logic sat_w11_re, sat_w11_im;
        logic sat_w12_re, sat_w12_im;
        logic sat_w21_re, sat_w21_im;
        logic sat_w22_re, sat_w22_im;
    } rtl_out_t;

    rtl_out_t rtl_captured[NUM_TESTS];

    initial begin
        for (int i = 0; i < NUM_TESTS; i++) begin
            tests_h[i].h11_re = 16'sd256; tests_h[i].h11_im = 16'sd0;
            tests_h[i].h12_re = 16'sd0;   tests_h[i].h12_im = 16'sd0;
            tests_h[i].h21_re = 16'sd0;   tests_h[i].h21_im = 16'sd0;
            tests_h[i].h22_re = 16'sd256; tests_h[i].h22_im = 16'sd0;
            if (i < 4) begin
                tests_a[i].a11    = $urandom_range(1, 16);
                tests_a[i].a22    = $urandom_range(1, 16);
                tests_a[i].a12_re = $urandom_range(1, 4);
                tests_a[i].a12_im = $urandom_range(1, 4);
            end else if (i < 8) begin
                tests_a[i].a11    = $urandom_range(16, 256) * 4;
                tests_a[i].a22    = $urandom_range(16, 256) * 4;
                tests_a[i].a12_re = $urandom_range(16, 256) / 4;
                tests_a[i].a12_im = $urandom_range(16, 256) / 4;
            end else if (i < 12) begin
                tests_a[i].a11    = $urandom_range(256, 4096) * 4;
                tests_a[i].a22    = $urandom_range(256, 4096) * 4;
                tests_a[i].a12_re = $urandom_range(256, 4096) / 4;
                tests_a[i].a12_im = $urandom_range(256, 4096) / 4;
            end else begin
                tests_a[i].a11    = $urandom_range(4096, 65535);
                tests_a[i].a22    = $urandom_range(4096, 65535);
                tests_a[i].a12_re = $urandom_range(4096, 16393);
                tests_a[i].a12_im = $urandom_range(4096, 16393);
            end
        end
    end

    int test_idx;
    int errors = 0;
    int cycle_cnt = 0;

    initial begin
        i_h11_re = 0; i_h11_im = 0; i_h12_re = 0; i_h12_im = 0;
        i_h21_re = 0; i_h21_im = 0; i_h22_re = 0; i_h22_im = 0;
        i_a11    = 0; i_a22    = 0; i_a12_re = 0; i_a12_im = 0;
        i_w11_re_sync = 0; i_w11_im_sync = 0; i_w12_re_sync = 0; i_w12_im_sync = 0;
        i_w21_re_sync = 0; i_w21_im_sync = 0; i_w22_re_sync = 0; i_w22_im_sync = 0;
        i_a11_re_signed = 0; i_a11_im_signed = 0; i_a12_re_signed = 0; i_a12_im_signed = 0;
        i_a21_re_signed = 0; i_a21_im_signed = 0; i_a22_re_signed = 0; i_a22_im_signed = 0;

        rst = 1;
        repeat (3) @(posedge clk);
        rst = 0;
        repeat (2) @(posedge clk);

        fork
            begin
                i_stb = 1;
                for (test_idx = 0; test_idx < NUM_TESTS; test_idx++) begin
                    i_h11_re = tests_h[test_idx].h11_re[H_WIDTH-1:0];
                    i_h11_im = tests_h[test_idx].h11_im[H_WIDTH-1:0];
                    i_h12_re = tests_h[test_idx].h12_re[H_WIDTH-1:0];
                    i_h12_im = tests_h[test_idx].h12_im[H_WIDTH-1:0];
                    i_h21_re = tests_h[test_idx].h21_re[H_WIDTH-1:0];
                    i_h21_im = tests_h[test_idx].h21_im[H_WIDTH-1:0];
                    i_h22_re = tests_h[test_idx].h22_re[H_WIDTH-1:0];
                    i_h22_im = tests_h[test_idx].h22_im[H_WIDTH-1:0];
                    i_a11    = tests_a[test_idx].a11[A_WIDTH-1:0];
                    i_a22    = tests_a[test_idx].a22[A_WIDTH-1:0];
                    i_a12_re = tests_a[test_idx].a12_re[A_WIDTH-1:0];
                    i_a12_im = tests_a[test_idx].a12_im[A_WIDTH-1:0];

                    // Расчет эталона на Си-модели
                    w_matrix(
                        tests_h[test_idx],
                        tests_a[test_idx],
                        A_WIDTH, H_WIDTH, DET_WIDTH, FRAC_WIDTH,
                        USE_INTRP, INTRP_WIDTH,
                        DET_INV_WIDTH, DET_INV_ROUND_WIDTH, DET_INV_CLIP_WIDTH,
                        M_WIDTH, M_CLIP, W_WIDTH, W_CLIP,
                        c_exp_w[test_idx],
                        c_exp_sat[test_idx]
                    );

                    @(posedge clk);
                end
                i_stb = 0;
            end

            begin
                for (int i = 0; i < NUM_TESTS + 18; i++) begin
                    if (cycle_cnt - 12 >= 0 && cycle_cnt - 12 < NUM_TESTS) begin
                        automatic int idx = cycle_cnt - 12;
                        rtl_captured[idx].w11_re = o_w11_re; rtl_captured[idx].w11_im = o_w11_im;
                        rtl_captured[idx].w12_re = o_w12_re; rtl_captured[idx].w12_im = o_w12_im;
                        rtl_captured[idx].w21_re = o_w21_re; rtl_captured[idx].w21_im = o_w21_im;
                        rtl_captured[idx].w22_re = o_w22_re; rtl_captured[idx].w22_im = o_w22_im;

                        rtl_captured[idx].sat_w11_re = o_sat_w11_re; rtl_captured[idx].sat_w11_im = o_sat_w11_im;
                        rtl_captured[idx].sat_w12_re = o_sat_w12_re; rtl_captured[idx].sat_w12_im = o_sat_w12_im;
                        rtl_captured[idx].sat_w21_re = o_sat_w21_re; rtl_captured[idx].sat_w21_im = o_sat_w21_im;
                        rtl_captured[idx].sat_w22_re = o_sat_w22_re; rtl_captured[idx].sat_w22_im = o_sat_w22_im;

                        i_w11_re_sync = o_w11_re; i_w11_im_sync = o_w11_im;
                        i_w12_re_sync = o_w12_re; i_w12_im_sync = o_w12_im;
                        i_w21_re_sync = o_w21_re; i_w21_im_sync = o_w21_im;
                        i_w22_re_sync = o_w22_re; i_w22_im_sync = o_w22_im;

                        i_a11_re_signed = $signed({1'b0, tests_a[idx].a11[A_WIDTH-1:0]});
                        i_a11_im_signed = '0;
                        i_a12_re_signed = $signed(tests_a[idx].a12_re[A_WIDTH-1:0]);
                        i_a12_im_signed = $signed(tests_a[idx].a12_im[A_WIDTH-1:0]);
                        i_a21_re_signed = $signed(tests_a[idx].a12_re[A_WIDTH-1:0]);
                        i_a21_im_signed = -$signed({tests_a[idx].a12_im[A_WIDTH-1], tests_a[idx].a12_im[A_WIDTH-1:0]});
                        i_a22_re_signed = $signed({1'b0, tests_a[idx].a22[A_WIDTH-1:0]});
                        i_a22_im_signed = '0;
                    end

                    @(posedge clk);
                    cycle_cnt++;
                end
            end
        join

        $display("=== TESTBENCH ===");
        for (test_idx = 0; test_idx < NUM_TESTS; test_idx++) begin
            check_outputs(test_idx, rtl_captured[test_idx], c_exp_w[test_idx], c_exp_sat[test_idx]);
        end

        $display("\n==========================================");
        if (errors == 0) begin
            $display("TEST PASSED: All %0d tests matched C model", NUM_TESTS);
        end else begin
            $error("TEST FAILED: %0d errors detected in %0d tests!", errors, NUM_TESTS);
        end
        $display("==========================================\n");
    end

    task automatic check_outputs(
        input int            idx,
        input rtl_out_t      rtl,
        input w_matrix_t     exp_w,
        input w_matrix_sat_t exp_sat
    );
        int local_errors = 0;

        if (rtl.w11_re !== exp_w.w11_re[W_WIDTH-1:0] || rtl.w11_im !== exp_w.w11_im[W_WIDTH-1:0] ||
            rtl.w12_re !== exp_w.w12_re[W_WIDTH-1:0] || rtl.w12_im !== exp_w.w12_im[W_WIDTH-1:0] ||
            rtl.w21_re !== exp_w.w21_re[W_WIDTH-1:0] || rtl.w21_im !== exp_w.w21_im[W_WIDTH-1:0] ||
            rtl.w22_re !== exp_w.w22_re[W_WIDTH-1:0] || rtl.w22_im !== exp_w.w22_im[W_WIDTH-1:0]) begin
            $error("  ERROR [Test %0d] W mismatch:\n    RTL: (%0d,%0d) (%0d,%0d) (%0d,%0d) (%0d,%0d)\n    EXP: (%0d,%0d) (%0d,%0d) (%0d,%0d) (%0d,%0d)",
                idx,
                rtl.w11_re, rtl.w11_im, rtl.w12_re, rtl.w12_im, rtl.w21_re, rtl.w21_im, rtl.w22_re, rtl.w22_im,
                $signed(exp_w.w11_re[W_WIDTH-1:0]), $signed(exp_w.w11_im[W_WIDTH-1:0]),
                $signed(exp_w.w12_re[W_WIDTH-1:0]), $signed(exp_w.w12_im[W_WIDTH-1:0]),
                $signed(exp_w.w21_re[W_WIDTH-1:0]), $signed(exp_w.w21_im[W_WIDTH-1:0]),
                $signed(exp_w.w22_re[W_WIDTH-1:0]), $signed(exp_w.w22_im[W_WIDTH-1:0]));
            local_errors++;
        end

        if (rtl.sat_w11_re !== exp_sat.sat_w11_re[0] || rtl.sat_w11_im !== exp_sat.sat_w11_im[0] ||
            rtl.sat_w12_re !== exp_sat.sat_w12_re[0] || rtl.sat_w12_im !== exp_sat.sat_w12_im[0] ||
            rtl.sat_w21_re !== exp_sat.sat_w21_re[0] || rtl.sat_w21_im !== exp_sat.sat_w21_im[0] ||
            rtl.sat_w22_re !== exp_sat.sat_w22_re[0] || rtl.sat_w22_im !== exp_sat.sat_w22_im[0]) begin
            $error("  ERROR [Test %0d] SAT flags mismatch!", idx);
            local_errors++;
        end

        if (local_errors == 0) begin
            $display("  Test %0d PASSED", idx);
        end else begin
            errors += local_errors;
        end
    endtask

endmodule