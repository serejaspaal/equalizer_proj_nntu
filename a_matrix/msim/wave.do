onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -noupdate -radix binary /a_matrix_tb/clk
add wave -noupdate -radix binary /a_matrix_tb/rst
add wave -noupdate -radix binary /a_matrix_tb/i_stb
add wave -noupdate -radix binary /a_matrix_tb/o_stb

# Inputs: raw signed/unsigned integers
add wave -noupdate -radix decimal /a_matrix_tb/i_h11_re
add wave -noupdate -radix decimal /a_matrix_tb/i_h11_im
add wave -noupdate -radix decimal /a_matrix_tb/i_h12_re
add wave -noupdate -radix decimal /a_matrix_tb/i_h12_im
add wave -noupdate -radix decimal /a_matrix_tb/i_h21_re
add wave -noupdate -radix decimal /a_matrix_tb/i_h21_im
add wave -noupdate -radix decimal /a_matrix_tb/i_h22_re
add wave -noupdate -radix decimal /a_matrix_tb/i_h22_im
add wave -noupdate -radix unsigned /a_matrix_tb/i_c11
add wave -noupdate -radix unsigned /a_matrix_tb/i_c22

# Inputs: interpreted as Q8.8 real values
add wave -noupdate /a_matrix_tb/i_h11_re_fp
add wave -noupdate /a_matrix_tb/i_h11_im_fp
add wave -noupdate /a_matrix_tb/i_h12_re_fp
add wave -noupdate /a_matrix_tb/i_h12_im_fp
add wave -noupdate /a_matrix_tb/i_h21_re_fp
add wave -noupdate /a_matrix_tb/i_h21_im_fp
add wave -noupdate /a_matrix_tb/i_h22_re_fp
add wave -noupdate /a_matrix_tb/i_h22_im_fp
add wave -noupdate /a_matrix_tb/i_c11_fp
add wave -noupdate /a_matrix_tb/i_c22_fp

# Outputs: raw integers (RTL) and expected C-model values
add wave -noupdate -radix unsigned /a_matrix_tb/o_a11
add wave -noupdate -radix unsigned /a_matrix_tb/o_a22
add wave -noupdate -radix decimal /a_matrix_tb/o_a12_re
add wave -noupdate -radix decimal /a_matrix_tb/o_a12_im
add wave -noupdate -radix decimal /a_matrix_tb/expected_a11_wave
add wave -noupdate -radix decimal /a_matrix_tb/expected_a22_wave
add wave -noupdate -radix decimal /a_matrix_tb/expected_a12_re_wave
add wave -noupdate -radix decimal /a_matrix_tb/expected_a12_im_wave

# Outputs: interpreted as Q16.16 real values (RTL vs C reference)
add wave -noupdate /a_matrix_tb/o_a11_fp
add wave -noupdate /a_matrix_tb/expected_a11_fp
add wave -noupdate /a_matrix_tb/o_a22_fp
add wave -noupdate /a_matrix_tb/expected_a22_fp
add wave -noupdate /a_matrix_tb/o_a12_re_fp
add wave -noupdate /a_matrix_tb/expected_a12_re_fp
add wave -noupdate /a_matrix_tb/o_a12_im_fp
add wave -noupdate /a_matrix_tb/expected_a12_im_fp

add wave -noupdate -radix binary /a_matrix_tb/o_sat_a11
add wave -noupdate -radix binary /a_matrix_tb/o_sat_a22
add wave -noupdate -radix binary /a_matrix_tb/o_sat_a12_re
add wave -noupdate -radix binary /a_matrix_tb/o_sat_a12_im

add wave -noupdate -radix decimal /a_matrix_tb/sent
add wave -noupdate -radix decimal /a_matrix_tb/checked
add wave -noupdate -radix decimal /a_matrix_tb/errors

TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 220
configure wave -valuecolwidth 130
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