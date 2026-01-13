# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Thu Dec 11 14:55:39 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source syn.tcl
# set_attribute information_level 9
# set_attribute hdl_unconnected_value 0
# set_attribute hdl_track_filename_row_col true
# set_attribute syn_generic_effort $GEN_EFF
# set_attribute syn_map_effort 	 $MAP_EFF
# set_attribute syn_opt_effort 	 $OPT_EFF
# create_library_domain {1v08_max 0v9_max}
# set_attribute library {../LIBS/lib/slow_vdd1v2_extvdd1v2.lib \
#			../LIBS/lib/slow_vdd1v2_extvdd1v0.lib \
#			../LIBS/lib/slow_vdd1v2.lib} 1v08_max
# set_attribute library {../LIBS/lib/slow_vdd1v0_extvdd1v2.lib \
#			../LIBS/lib/slow_vdd1v0_extvdd1v0.lib ../LIBS/lib/slow_vdd1v0.lib} 0v9_max
# check_library
# set_attribute avoid false [find / -libcell HSWX1]
# set_attribute lef_library {../LIBS/lef/gsclib045_macro.lef ../LIBS/lef/gsclib045_tech.lef}
# set_attribute tns_opto 		true
# set_attribute lp_power_unit 	uW
# read_hdl $rtl_file
# elaborate $DESIGN
# puts "Runtime & Memory after 'read_hdl'"
# timestat Elaboration
# check_design -unresolved
# uniquify $DESIGN
# set_attribute clp_ignore_ls_high_to_low true
# set init_time [get_attr runtime /]
# read_power_intent -1801 $upf_file -module $DESIGN
read_power_intent -1801 $upf_file -module $DESIGN
apply_power_intent
set_attribute library_domain 1v08_max PDcore
set_attribute library_domain 0v9_max PD1
set_attribute library_domain 0v9_max PD2
puts "Runtime for read_power_intent -1801 command is [expr [get_attr runtime /] - $init_time] secs"
commit_power_intent
read_sdc top.sdc
syn_gen
puts "Runtime & Memory after 'syn_gen'"
timestat GENERIC
syn_map
puts "Runtime & Memory after 'syn_map'"
timestat MAPPED
write -m  > $im_netlist
write -lec > $lec_netlist
write_do_lec -top $DESIGN -revised_design ${lec_netlist} -logfile ${lec_logfile} -flat -no_exit > ${lec_im_dofile}
syn_opt
puts "Runtime & Memory after incremental synthesis"
timestat INCREMENTAL
write -m > $syn_netlist
write_do_lec -top $DESIGN -golden_design ${lec_netlist} -revised_design ${syn_netlist} -logfile ${lec_final_logfile} -flat -no_exit > ${lec_final_dofile}
puts "The following low power cells have been inserted"
report power_intent_instances -detail
puts "Final Runtime & Memory."
timestat FINAL
puts "============================"
puts "Synthesis Finished ........."
puts "============================"
gui_show
report_constraint
\

report_timing_summary
report_logic_levels_histogram
report
report area
report congestion
report clocks
report clock_groups
report clock_gating
check_design
check_design Constant Leaf Pin(s)
check_design -all
report area
report power_intent
report power
report case_analysis
report qor
check_library
exit
