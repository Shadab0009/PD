// Setup stuff
setenv RTL_DIR ../RTL
setenv UPF_DIR ../1801
setenv LIB_DIR ../LIBS/lib
setenv LEF_DIR ../LIBS/lef
set log file qc_presyn.log -repl

// LP options
set lowpower option -native_1801 -analysis_style pre_syn -power_voltage_tolerance 0:0.25

// Read LEF files
read lef file $LEF_DIR/gsclib045_macro.lef \
              $LEF_DIR/gsclib045_tech.lef
// Read libraries
read library -statetable -liberty -lp \
        $LIB_DIR/slow_vdd1v0_extvdd1v0.lib \
        $LIB_DIR/slow_vdd1v0_extvdd1v2.lib \
        $LIB_DIR/slow_vdd1v0.lib \
        $LIB_DIR/slow_vdd1v2_extvdd1v0.lib \
        $LIB_DIR/slow_vdd1v2_extvdd1v2.lib \
        $LIB_DIR/slow_vdd1v2.lib
analyze library -lowpower

// Read RTL
read design -verilog $RTL_DIR/top.v

// Read CPF file
read power intent -1801 $UPF_DIR/top.upf

