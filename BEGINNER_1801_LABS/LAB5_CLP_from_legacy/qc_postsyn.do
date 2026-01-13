// Setup
setenv UPF_DIR 		../1801
setenv SYNTH_DIR 	../LAB4_GENUS_LEGACY
setenv LIB_DIR 		../LIBS/lib
setenv LEF_DIR 		../LIBS/lef

set log file qc_postsyn.log -repl

// LP Options
set lowpower option -native_1801 -1801_analysis_style post_syn
set lowpower option -power_voltage_tolerance 0:0.25

// Read LEF files
read lef file $LEF_DIR/gsclib045_macro.lef \
              $LEF_DIR/gsclib045_tech.lef

// Read Libraries
read library -statetable -liberty -lp \
	$LIB_DIR/slow_vdd1v0_extvdd1v0.lib \
	$LIB_DIR/slow_vdd1v0_extvdd1v2.lib \
	$LIB_DIR/slow_vdd1v0.lib \
	$LIB_DIR/slow_vdd1v2_extvdd1v0.lib \
	$LIB_DIR/slow_vdd1v2_extvdd1v2.lib \
	$LIB_DIR/slow_vdd1v2.lib

// Read RTL
read design -verilog $SYNTH_DIR/top.vg

// Read UPF file
read power intent -1801 $UPF_DIR/top.upf
