set log file lec_phy_1801.log -replace
set lowpower option -power_domain_check
set lowpower option -native_1801 -golden_analysis_style post_synthesis -revised_analysis_style post_route

set undefined cell black_box -noascend -both

//Read Library for both Golden and Revised Designs
read lef file -revised ../LIBS/lef/gsclib045_tech.lef \
              ../LIBS/lef/gsclib045_macro.lef

read library -liberty -statetable -lp all ../LIBS/lib/* -both

//Read synthesized netlist
read design -verilog -golden -lastmod \
	../LAB4_GENUS_LEGACY/top.vg


//Read physical netlist
read design -verilog -revised -lastmod \
	../LAB6_CLP_POSTROUTE/top_phy.vg


//Read power intent for both golden and revised 
read power intent -1801 ../1801/top.upf -golden
read power intent -1801 ../1801/top.upf -revised

substitute blackbox model -golden
report design data
report black box

uniquify -all -nolib
//set flatten model -seq_constant -seq_constant_x_to 0
//set flatten model -nodff_to_dlat_zero -nodff_to_dlat_feedback
set analyze option -auto

assign pin direction OUT top VDD1 -revised
assign pin direction OUT top VDD2 -revised
add ignored outputs VDD1 -revised
add ignored outputs VDD2 -revised
set system mode lec

// report mapped points
report unmapped points -summary
report unmapped points -extra -unreachable -notmapped

//analyze setup -verbose -effort ultra
add compared points -all

// report compared points
compare

// report compare data
report compare data -class nonequivalent -class abort -class notcompared
report verification -verbose
report statistics

compare power consistency
report compared consistency

vpxmode
//**************************************************************************
//* Automatically tries to resolve any remaining abort points
//**************************************************************************
analyze abort -compare

//**************************************************************************
//* Generates the compare data reports
//**************************************************************************
tclmode
rm -rf reports
mkdir reports
vpxmode
report compare data -noneq > reports/noneq.rpt
report compare data -abort > reports/abort.rpt
