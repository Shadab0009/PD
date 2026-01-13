// Setup stuff
setenv UPF_DIR ../1801
setenv LEF_DIR ../LIBS/lef
setenv LIB_DIR ../LIBS/lib
set log file qc_postroute.log -repl

// LP options
set lowpower option -native_1801 -analysis_style post_route -power_voltage_tolerance 0:0.25

// Read libraries
read lef file $LEF_DIR/gsclib045_tech.lef \
              $LEF_DIR/gsclib045_macro.lef
read library -statetable -liberty -lp \
        $LIB_DIR/slow_vdd1v0_extvdd1v0.lib \
        $LIB_DIR/slow_vdd1v0_extvdd1v2.lib \
        $LIB_DIR/slow_vdd1v0.lib \
        $LIB_DIR/slow_vdd1v2_extvdd1v0.lib \
        $LIB_DIR/slow_vdd1v2_extvdd1v2.lib \
        $LIB_DIR/slow_vdd1v2.lib
analyze library -lowpower

// Read RTL
read design -verilog ./top_phy.vg 

// Read 1801 file
read power intent -1801 $UPF_DIR/top.upf


