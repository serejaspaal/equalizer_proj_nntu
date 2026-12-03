onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -noupdate -divider {Clock}
add wave -noupdate /s_recover_tb/clk
add wave -noupdate /s_recover_tb/rst
add wave -noupdate /s_recover_tb/i_stb
add wave -noupdate /s_recover_tb/o_stb
add wave -noupdate -radix unsigned /s_recover_tb/test_idx

add wave -noupdate -divider {Inputs W (raw, 8.8)}
add wave -noupdate -radix decimal /s_recover_tb/i_w11_re
add wave -noupdate -radix decimal /s_recover_tb/i_w11_im
add wave -noupdate -radix decimal /s_recover_tb/i_w12_re
add wave -noupdate -radix decimal /s_recover_tb/i_w12_im
add wave -noupdate -radix decimal /s_recover_tb/i_w21_re
add wave -noupdate -radix decimal /s_recover_tb/i_w21_im
add wave -noupdate -radix decimal /s_recover_tb/i_w22_re
add wave -noupdate -radix decimal /s_recover_tb/i_w22_im

add wave -noupdate -divider {Inputs S (raw, 8.8)}
add wave -noupdate -radix decimal /s_recover_tb/i_s11_re
add wave -noupdate -radix decimal /s_recover_tb/i_s11_im
add wave -noupdate -radix decimal /s_recover_tb/i_s21_re
add wave -noupdate -radix decimal /s_recover_tb/i_s21_im

add wave -noupdate -divider {Outputs: raw int}
add wave -noupdate -radix decimal -label {act s11_re int} /s_recover_tb/o_s11_re
add wave -noupdate -radix decimal -label {act s11_im int} /s_recover_tb/o_s11_im
add wave -noupdate -radix decimal -label {act s21_re int} /s_recover_tb/o_s21_re
add wave -noupdate -radix decimal -label {act s21_im int} /s_recover_tb/o_s21_im

add wave -noupdate -divider {C model}
add wave -noupdate -radix decimal -expand -label {exp_pipe[5]} {/s_recover_tb/exp_pipe[5]}

add wave -noupdate -divider {Outputs: fp 18.16}
add wave -noupdate -label {act s11_re fp} /s_recover_tb/o_s11_re_fp
add wave -noupdate -label {act s11_im fp} /s_recover_tb/o_s11_im_fp
add wave -noupdate -label {act s21_re fp} /s_recover_tb/o_s21_re_fp
add wave -noupdate -label {act s21_im fp} /s_recover_tb/o_s21_im_fp

add wave -noupdate -divider {Expected: fp 18.16}
add wave -noupdate -label {exp s11_re fp} /s_recover_tb/e_s11_re_fp
add wave -noupdate -label {exp s11_im fp} /s_recover_tb/e_s11_im_fp
add wave -noupdate -label {exp s21_re fp} /s_recover_tb/e_s21_re_fp
add wave -noupdate -label {exp s21_im fp} /s_recover_tb/e_s21_im_fp

add wave -noupdate -divider {Sat}
add wave -noupdate /s_recover_tb/o_sat_s11_re
add wave -noupdate /s_recover_tb/o_sat_s11_im
add wave -noupdate /s_recover_tb/o_sat_s21_re
add wave -noupdate /s_recover_tb/o_sat_s21_im

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {91 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 260
configure wave -valuecolwidth 140
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {320 ns}