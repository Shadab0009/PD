# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Fri Dec 12 12:34:09 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source syn.tcl
check_library
set_db lib_cell
set_db lib_cell HSWX1
set_db -lib_cell HSWX1
set_db librar
set_db library
set_db library_set
set_db library_sets
set_db library_domains
set_db library_domain
;
set_db library_domain:
set_db lib_cell HSWX1
get_liberty_attribute
get_libs
get_lib_domains
get_lib_cells HSWX1
get_license_version
get_lib_pins
get_design
get_designs
get_designs top
get_design top
get_read_files
report_timing
get_cell
get_cells
get_path_groups
getMegaCmdSubCommands
get_arcs
get_arcs -of_objects inst1/g91__5107
get_liberty_attribute
get_liberty_attribute inst1/count_reg[0]
get_liberty_attribute
get_liberty_attribute inst1/count_reg[0] lib_pin
get_liberty_attribute pin inst1/count_reg[0]
get_fanout
get_db inst1/count_reg[0] .lib_cell.name
get_db inst1/count_reg[0] obj_type:lib_cell
get_db inst1/count_reg[0] .lib_cell.library_domain
get_db [vfind -instance {inst1/count_reg[0]}] .lib_cell.name
vfind -instance inst1/*
get_db [vfind -inst inst1/count_reg\[0\]] .lib_cell.name
get_db [vfind -inst inst1/count_reg*0*] .lib_cell.name
get_db [vfind -pin inst1/count_reg[0]/D] .capacitance
get_db [vfind -net n_12] .total_capacitance
report_timing -pin inst1/count_reg[0]/D
report_timing -through inst1/count_reg[0]/D
get_db [vfind -net n_12] .fanout
get_db [vfind -pin inst1/U2/Y] .net.fanout
llength [get_db [vfind -inst inst1] .pins -if {.direction=="in"}]
get_db [vfind -pin inst1/count_reg[0]/D]
get_db [vfind -pin inst1/count_reg[0]/D] .?
get_db [vfind -pin inst1/count_reg[0]/D] .lib_pin.capacitance_max_rise
vfind -pin inst1/count_reg[0]/Q
set pin1 vfind -pin inst1/count_reg[0]/Q
set pin1 {vfind -pin inst1/count_reg[0]/Q}
set pin1 [vfind -pin inst1/count_reg[0]/Q]
get_db $pin1 .net.total_capacitance
ls -verbose [vfind -pin inst1/count_reg[0]/Q]
get_db $pin1 .net.capacitance
get_db $pin1 .net.wire_capacitance
get_db $pin1 .net.pin_capacitance
get_db $pin1 .net
get_nets -of_objects top/inst1/count[0]_29
get_nets -of_objects top/inst1/count[0]
get_net -of_objects top/inst1/count[0]
get_nets -of_objects top/inst1
get_nets -of_objects top/inst1/count[0]_29
report_timing -lint
report_timing -lint -verbose
check_design -unresolved
check_design -all
check_design -all -verbose
report_logic_levels_histogram
exit
