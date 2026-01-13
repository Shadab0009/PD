
# NC-Sim Command File
# TOOL:	ncsim	08.20-d001
#
#
# You can restore this configuration with:
#
#     ncverilog -f run.f +tcl+restore.tcl
#

set tcl_prompt1 {puts -nonewline "ncsim> "}
set tcl_prompt2 {puts -nonewline "> "}
set vlog_format %h
set vhdl_format %v
set real_precision 6
set display_unit auto
set time_unit module
set heap_garbage_size -200
set heap_garbage_time 0
set assert_report_level note
set assert_stop_level error
set autoscope yes
set assert_1164_warnings yes
set pack_assert_off {}
set severity_pack_assert_off {note warning}
set assert_output_stop_level failed
set tcl_debug_level 0
set relax_path_name 1
set vhdl_vcdmap XX01ZX01X
set intovf_severity_level ERROR
set probe_screen_format 0
set rangecnst_severity_level ERROR
set textio_severity_level ERROR
set vital_timing_checks_on 1
set vlog_code_show_force 0
set assert_count_attempts 1
set tcl_all64 false
set tcl_runerror_exit false
set assert_report_incompletes 1
alias . run
alias quit exit
database -open -vcd -into verilog.dump _verilog.dump1 -timescale fs
database -open -vcd -into test.vcd _test.vcd1 -timescale fs
database -open -shm -into ncsim.shm ncsim.shm -default
probe -create -database ncsim.shm tb -all -depth all
probe -create -database ncsim.shm tb.top_inst.clk tb.top_inst.reset -waveform
probe -create -database ncsim.shm tb -all -depth all
probe -create -database ncsim.shm tb.top_inst.iso1_n tb.top_inst.pso1 tb.top_inst.restore1 tb.top_inst.inst1.count -waveform
probe -create -database ncsim.shm tb -all -depth all
probe -create -database ncsim.shm tb.top_inst.iso2_n tb.top_inst.pso2 tb.top_inst.restore2 tb.top_inst.inst2.count -waveform
probe -create -database ncsim.shm tb -all -depth all
probe -create -database ncsim.shm tb.top_inst.out1 -waveform
