transcript on
vlib work

vlog -sv ../../lib/sum/src/sum.sv ../../lib/sum/mdl/sum.c
vlog -sv ../../lib/mult/src/mult.sv ../../lib/mult/mdl/mult.c
vlog -sv ../../lib/cmult/src/cmult.sv
vlog -sv ../../lib/round/src/round.sv ../../lib/round/mdl/round.c
vlog -sv ../../lib/dline/src/dline.sv
vlog -sv ../../lib/cmodule/src/cmodule.sv ../../lib/cmodule/mdl/cmodule.c
vlog -sv ../../lib/cmult_a_real_b_coupl/src/cmult_a_real_b_coupl.sv ../../lib/cmult_a_real_b_coupl/mdl/cmult_a_real_b_coupl.c
vlog -sv ../../lib/cmult_b_coupl/src/cmult_b_coupl.sv ../../lib/cmult_b_coupl/mdl/cmult_b_coupl.c
vlog -sv ../../lib/cmult_both_coupl/src/cmult_both_coupl.sv ../../lib/cmult_both_coupl/mdl/cmult_both_coupl.c
vlog -sv ../../lib/cmult_a_real/src/cmult_a_real.sv ../../lib/cmult_a_real/mdl/cmult_a_real.c

vlog -sv ../../func_reverse/src/func_reverse.sv ../../func_reverse/mdl/func_reverse.c
vlog -sv ../../func_reverse/src/linear_intrp.sv ../../func_reverse/mdl/linear_intrp.c
vlog -sv ../../func_reverse/src/block_ram.sv

vlog -sv ../../cmult_matrix_on_real/src/cmult_matrix_on_real.sv ../../cmult_matrix_on_real/mdl/cmult_matrix_on_real.c

vlog -sv ../../a_det/src/a_det.sv ../../a_det/mdl/a_det.c

vlog -sv ../../m_matrix/src/bot_block_m_matrix.sv
vlog -sv ../../m_matrix/src/top_block_m_matrix.sv
vlog -sv ../../m_matrix/src/m_matrix.sv ../../m_matrix/mdl/m_matrix.c

vlog -sv ../../a_main_diag/src/a_main_diag.sv
vlog -sv ../../a_side_diag/src/a_side_diag.sv
vlog -sv ../../a_matrix/src/a_matrix.sv

vlog -sv ../../w_matrix/src/w_matrix.sv ../../w_matrix/src/reverse.sv ../../w_matrix/mdl/w_matrix.c

vlog -sv ../../s_recover/src/one_block_s_recover.sv
vlog -sv ../../s_recover/src/s_recover.sv

vlog -sv ../src/eq_su_mimo_2x2.sv

vlog -sv ../tb/eq_su_mimo_2x2_tb.sv

vsim -t 1ns -voptargs="+acc" eq_su_mimo_2x2_tb

do wave.do

view wave
view structure
view signals

run 500ns