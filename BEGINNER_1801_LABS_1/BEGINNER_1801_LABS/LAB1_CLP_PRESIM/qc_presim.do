// SETUP
setenv RTL_DIR ../RTL
setenv UPF_DIR ../1801
set log file qc_presim.log -replace

//LP Options
set lowpower option -native_1801
set lowpower option -analysis_style pre_simulation
set lowpower option -power_voltage_tolerance 0:0.25
//Read RTL
read design -verilog $RTL_DIR/top.v

//Read 1801
read power intent -1801 $UPF_DIR/top.upf
