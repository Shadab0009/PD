# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Thu Dec 11 16:17:33 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source syn.tcl
gui_show
report_case_analysis
report_summary
report_qor
check_library
check_power_
check_power_intent
check_design
check_design -all
check_design -threshold_fanout
report_timing_summary
report_timing
report_constraint
report_constraint -all_violators
report_constraint -check_type all
report_constraint -check_type setup
report_constraint -check_type
report_constraint -all_violators -check_type setup
man report_constraint
report_constraint -drv_violation_type max_transition
report_constraint -drv_violation_type max_transition max_capacitance
report_constraint -drv_violation_type max_transition -all_violators
report_constraint  -all_violators
report_constraint -all_violators -check_type clock
report_constraint -all_violators -check_type clock_period
exit
