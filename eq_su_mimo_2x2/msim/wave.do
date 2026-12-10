onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /eq_su_mimo_2x2_tb/H_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/C_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/A_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/FRAC_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/USE_DSP_VALUE
add wave -noupdate /eq_su_mimo_2x2_tb/USE_INTRP
add wave -noupdate /eq_su_mimo_2x2_tb/INTRP_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/DET_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/DET_INV_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/DET_INV_ROUND_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/DET_INV_CLIP_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/M_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/M_CLIP
add wave -noupdate /eq_su_mimo_2x2_tb/W_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/W_CLIP
add wave -noupdate /eq_su_mimo_2x2_tb/S_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/SR_WIDTH
add wave -noupdate /eq_su_mimo_2x2_tb/A_LATENCY
add wave -noupdate /eq_su_mimo_2x2_tb/W_LATENCY
add wave -noupdate /eq_su_mimo_2x2_tb/clk
add wave -noupdate /eq_su_mimo_2x2_tb/rst
add wave -noupdate /eq_su_mimo_2x2_tb/i_stb
add wave -noupdate /eq_su_mimo_2x2_tb/i_h11_re
add wave -noupdate /eq_su_mimo_2x2_tb/i_h11_im
add wave -noupdate /eq_su_mimo_2x2_tb/i_h12_re
add wave -noupdate /eq_su_mimo_2x2_tb/i_h12_im
add wave -noupdate /eq_su_mimo_2x2_tb/i_h21_re
add wave -noupdate /eq_su_mimo_2x2_tb/i_h21_im
add wave -noupdate /eq_su_mimo_2x2_tb/i_h22_re
add wave -noupdate /eq_su_mimo_2x2_tb/i_h22_im
add wave -noupdate /eq_su_mimo_2x2_tb/i_c11
add wave -noupdate /eq_su_mimo_2x2_tb/i_c22
add wave -noupdate /eq_su_mimo_2x2_tb/i_s11_re
add wave -noupdate /eq_su_mimo_2x2_tb/i_s11_im
add wave -noupdate /eq_su_mimo_2x2_tb/i_s21_re
add wave -noupdate /eq_su_mimo_2x2_tb/i_s21_im
add wave -noupdate /eq_su_mimo_2x2_tb/o_stb
add wave -noupdate /eq_su_mimo_2x2_tb/o_s11_re
add wave -noupdate /eq_su_mimo_2x2_tb/o_s11_im
add wave -noupdate /eq_su_mimo_2x2_tb/o_s21_re
add wave -noupdate /eq_su_mimo_2x2_tb/o_s21_im
add wave -noupdate /eq_su_mimo_2x2_tb/o_sat_s11_re
add wave -noupdate /eq_su_mimo_2x2_tb/o_sat_s11_im
add wave -noupdate /eq_su_mimo_2x2_tb/o_sat_s21_re
add wave -noupdate /eq_su_mimo_2x2_tb/o_sat_s21_im
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {296 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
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
WaveRestoreZoom {0 ns} {1 us}
