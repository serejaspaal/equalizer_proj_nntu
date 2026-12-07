onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -noupdate -radix binary /a_main_diag_tb/clk
add wave -noupdate -radix binary /a_main_diag_tb/rst
add wave -noupdate -radix binary /a_main_diag_tb/valid_in
add wave -noupdate -radix binary /a_main_diag_tb/valid_out

add wave -noupdate -radix decimal /a_main_diag_tb/i_h11_re
add wave -noupdate -radix decimal /a_main_diag_tb/i_h11_im
add wave -noupdate -radix decimal /a_main_diag_tb/i_h12_re
add wave -noupdate -radix decimal /a_main_diag_tb/i_h12_im
add wave -noupdate -radix decimal /a_main_diag_tb/i_h21_re
add wave -noupdate -radix decimal /a_main_diag_tb/i_h21_im
add wave -noupdate -radix decimal /a_main_diag_tb/i_h22_re
add wave -noupdate -radix decimal /a_main_diag_tb/i_h22_im

add wave -noupdate -radix decimal /a_main_diag_tb/i_c11
add wave -noupdate -radix decimal /a_main_diag_tb/i_c22

add wave -noupdate -radix decimal /a_main_diag_tb/o_a11
add wave -noupdate -radix decimal /a_main_diag_tb/o_a22
add wave -noupdate -radix binary /a_main_diag_tb/o_sat_a11
add wave -noupdate -radix binary /a_main_diag_tb/o_sat_a22

add wave -noupdate -radix decimal /a_main_diag_tb/expected_a11_pipe
add wave -noupdate -radix decimal /a_main_diag_tb/expected_a22_pipe
add wave -noupdate -radix binary /a_main_diag_tb/valid_pipe

add wave -noupdate -radix decimal /a_main_diag_tb/sent
add wave -noupdate -radix decimal /a_main_diag_tb/checked
add wave -noupdate -radix decimal /a_main_diag_tb/errors

TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 239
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
WaveRestoreZoom {0 ns} {300 ns}