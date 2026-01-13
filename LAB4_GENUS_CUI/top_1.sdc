set sdc_version 1.7

current_design top
set_units -time 1000.0ps
set_units -capacitance 1000.0fF

set_clock_gating_check -setup 0.0
create_clock -name "clk" -add -period 2.0 -waveform {0 1} [get_ports clk]
set_input_delay -clock [get_clocks clk] -add_delay 0.3 [get_ports clk]
set_ideal_net [get_nets iso1_n]
set_ideal_network [get_ports iso1_n]
set_ideal_net [get_nets iso2_n]
set_ideal_network [get_ports iso2_n]
set_wire_load_model "enclosed"
