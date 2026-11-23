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

vlog -sv ../../matrix_mult/src/matrix_mult.sv
vlog -sv ../../matrix_mult/src/one_block_matrix_mult.sv

vlog -sv ../src/w_matrix.sv ../src/reverse.sv ../mdl/w_matrix.c

vlog -sv ../tb/w_matrix_tb.sv

vsim -t 1ns -voptargs="+acc" w_matrix_tb

do wave.do

view wave
view structure
view signals

run 420ns