###########################################################
# Data Setup
###########################################################
set im_netlist 		top_im_1.vg
set syn_netlist 	top_1.vg
set lec_netlist         lec_im_1.vg
set lec_logfile         lec_im_1.log
set lec_im_dofile       lec_im_1.do
set lec_final_logfile   lec_final_1.log
set lec_final_dofile    lec_final_1.do

set GEN_EFF 		medium
set MAP_EFF 		medium
set OPT_EFF 		medium
set rtl_file 		../RTL/top.v
set upf_file 		../1801/top_1.upf
set DESIGN 		top

if {[file exists /proc/cpuinfo]} {
  sh grep "model name" /proc/cpuinfo
  sh grep "cpu MHz"    /proc/cpuinfo
}

set_db source_verbose 1
set_db information_level 9

set_db hdl_unconnected_value 0
set_db hdl_track_filename_row_col true

# Attributes control the synthesis efforts
set_db / .syn_generic_effort 	$GEN_EFF
set_db / .syn_map_effort 	$MAP_EFF
set_db / .syn_opt_effort 	$OPT_EFF

###########################################################
# Library Setup
###########################################################

#create_library_domain {1v08_max 0v9_max}

#set_db library_domain:1v08_max .library {../LIBS/lib/NanGate_15nm_OCL_slow_conditional_ccs.lib}
#set_db library_domain:0v9_max  .library {../LIBS/lib/NanGate_15nm_OCL_slow_conditional_ccs.lib}

#check_library

#set_db [vfind . -libcell HSWX1] .avoid false
#set_db / .lef_library {../LIBS/lef/gsclib045_macro.lef ../LIBS/lef/gsclib045_tech.lef}

###########################################################
# Multi-Voltage Library Setup (NanGate 15nm)
###########################################################

# 1. Create Voltage Domains 
#    0v88_max = High Performance Domain
#    0v72_max = Low Power Domain
create_library_domain {0v88_max 0v72_max}

# 2. Assign the High Voltage Library (0.88V) to the first bucket
#    Using 'fast' corner for the high-speed domain
set_db library_domain:0v88_max .library { \
    ../LIBS/lib/NanGate_15nm_OCL_fast_conditional_ccs.lib \
}

# 3. Assign the Low Voltage Library (0.72V) to the second bucket
#    Using 'slow' corner for the low-power domain
set_db library_domain:0v72_max .library { \
    ../LIBS/lib/NanGate_15nm_OCL_slow_conditional_ccs.lib \
}

# 4. LEF File (Physical Layout)
#    (Assuming you downloaded the LEF as discussed earlier)
set_db / .lef_library { \
    ../LIBS/lef/NanGate_15nm_OCL.macro.lef \
}


###########################################################
# Read NetList && Elab
###########################################################

set_db / .tns_opto 	true
set_db / .lp_power_unit uW

read_hdl $rtl_file
elaborate $DESIGN
puts "Runtime & Memory after 'read_hdl'"
timestat Elaboration
check_design -unresolved
uniquify $DESIGN
#Added to ignore level shifter for clk and reset signals
set_db / .clp_ignore_ls_high_to_low true
set init_time [get_db elapsed_runtime]

###########################################################
# Read 1801 and SDC
###########################################################

read_power_intent -1801 $upf_file -module $DESIGN
apply_power_intent

set_db [vfind . -power_domain PDcore] .library_domain [vfind . -library_domain 0v88_max]

#    PD1 and PD2 get the 0.72V bucket
set_db [vfind . -power_domain PD1]    .library_domain [vfind . -library_domain 0v72_max]
set_db [vfind . -power_domain PD2]    .library_domain [vfind . -library_domain 0v72_max]


puts "Runtime for read_power_intent -1801 command is [expr [get_db elapsed_runtime] - $init_time] secs"
commit_power_intent

read_sdc top.sdc

###########################################################
# Synth to Mapped with No incr
###########################################################
syn_gen
puts "Runtime & Memory after 'syn_gen'"
timestat GENERIC

syn_map
puts "Runtime & Memory after 'syn_map'"
timestat MAPPED

write -m  > $im_netlist

# Writes out setup for RTL - Intermediate Netlist LEC
write -lec > $lec_netlist
write_do_lec -top $DESIGN -revised_design ${lec_netlist} -logfile ${lec_logfile} -flat -no_exit > ${lec_im_dofile}

###########################################################
# Synth to Mapped with incr
###########################################################

syn_opt
puts "Runtime & Memory after incremental synthesis"
timestat INCREMENTAL
write -m > $syn_netlist

# Writes out setup for Intermediate Netlist - Final Netlist LEC
write_do_lec -top $DESIGN -golden_design ${lec_netlist} -revised_design ${syn_netlist} -logfile ${lec_final_logfile} -flat -no_exit > ${lec_final_dofile}

# Reports the LP Cells inserted by Genus.
puts "The following low power cells have been inserted"
report power_intent_instances -detail

puts "Final Runtime & Memory."
timestat FINAL
puts "============================"
puts "Synthesis Finished ........."
puts "============================"

