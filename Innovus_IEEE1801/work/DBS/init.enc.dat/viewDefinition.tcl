if {![namespace exists ::IMEX]} { namespace eval ::IMEX {} }
set ::IMEX::dataVar [file dirname [file normalize [info script]]]
set ::IMEX::libVar ${::IMEX::dataVar}/libs

create_library_set -name 0v9_max\
   -timing\
    [list ${::IMEX::libVar}/mmmc/slow.lib\
    ${::IMEX::libVar}/mmmc/slow_vdd1v0_extvdd1v2.lib\
    ${::IMEX::libVar}/mmmc/slow_vdd1v0_extvdd1v0.lib\
    ${::IMEX::libVar}/mmmc/RAM2P_128x16.lib\
    ${::IMEX::libVar}/mmmc/RAM2P_1024x32.lib]
create_library_set -name 1v08_max\
   -timing\
    [list ${::IMEX::libVar}/mmmc/slow.lib\
    ${::IMEX::libVar}/mmmc/slow_vdd1v2_extvdd1v2.lib\
    ${::IMEX::libVar}/mmmc/slow_vdd1v2_extvdd1v0.lib\
    ${::IMEX::libVar}/mmmc/RAM_4096x32.lib]
create_op_cond -name 1v08_max_oc_virtual -library_file ${::IMEX::libVar}/mmmc/slow.lib -P 1 -V 1.08 -T 125
create_op_cond -name 0v9_max_oc_virtual -library_file ${::IMEX::libVar}/mmmc/slow_vdd1v0_extvdd1v2.lib -P 1 -V 0.9 -T 125
create_op_cond -name off_virtual -library_file ${::IMEX::libVar}/mmmc/slow_vdd1v0_extvdd1v2.lib -P 1 -V 0 -T 125
create_rc_corner -name rc_cbest\
   -cap_table ${::IMEX::libVar}/mmmc/gpdk045.extended.CapTbl\
   -preRoute_res 1\
   -postRoute_res 1\
   -preRoute_cap 1\
   -postRoute_cap 1\
   -postRoute_xcap 1\
   -preRoute_clkres 0\
   -preRoute_clkcap 0\
   -T -40
create_rc_corner -name rc_cworst\
   -cap_table ${::IMEX::libVar}/mmmc/gpdk045.extended.CapTbl\
   -preRoute_res 1\
   -postRoute_res 1\
   -preRoute_cap 1\
   -postRoute_cap 1\
   -postRoute_xcap 1\
   -preRoute_clkres 0\
   -preRoute_clkcap 0\
   -T 125
create_delay_corner -name av_max1_dc\
   -library_set 1v08_max\
   -rc_corner rc_cworst
update_delay_corner -name av_max1_dc -power_domain PDcore\
   -library_set 1v08_max\
   -opcond_library slow\
   -opcond 1v08_max_oc_virtual
update_delay_corner -name av_max1_dc -power_domain PD09\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
update_delay_corner -name av_max1_dc -power_domain PDmac1\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond off_virtual
update_delay_corner -name av_max1_dc -power_domain PDmac2\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
create_delay_corner -name av_max4_dc\
   -library_set 1v08_max\
   -rc_corner rc_cworst
update_delay_corner -name av_max4_dc -power_domain PDcore\
   -library_set 1v08_max\
   -opcond_library slow\
   -opcond 1v08_max_oc_virtual
update_delay_corner -name av_max4_dc -power_domain PD09\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
update_delay_corner -name av_max4_dc -power_domain PDmac1\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond off_virtual
update_delay_corner -name av_max4_dc -power_domain PDmac2\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond off_virtual
create_delay_corner -name av_max2_dc\
   -library_set 1v08_max\
   -rc_corner rc_cworst
update_delay_corner -name av_max2_dc -power_domain PDcore\
   -library_set 1v08_max\
   -opcond_library slow\
   -opcond 1v08_max_oc_virtual
update_delay_corner -name av_max2_dc -power_domain PD09\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
update_delay_corner -name av_max2_dc -power_domain PDmac1\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
update_delay_corner -name av_max2_dc -power_domain PDmac2\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond off_virtual
create_delay_corner -name av_max3_dc\
   -library_set 1v08_max\
   -rc_corner rc_cworst
update_delay_corner -name av_max3_dc -power_domain PDcore\
   -library_set 1v08_max\
   -opcond_library slow\
   -opcond 1v08_max_oc_virtual
update_delay_corner -name av_max3_dc -power_domain PD09\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
update_delay_corner -name av_max3_dc -power_domain PDmac1\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
update_delay_corner -name av_max3_dc -power_domain PDmac2\
   -library_set 0v9_max\
   -opcond_library slow_vdd1v0_extvdd1v2\
   -opcond 0v9_max_oc_virtual
create_constraint_mode -name PMmacon\
   -sdc_files\
    [list /dev/null]
create_constraint_mode -name PMmacoff\
   -sdc_files\
    [list /dev/null]
create_constraint_mode -name PMmac1\
   -sdc_files\
    [list /dev/null]
create_constraint_mode -name PMmac2\
   -sdc_files\
    [list /dev/null]
create_analysis_view -name av_max1 -constraint_mode PMmac1 -delay_corner av_max1_dc
create_analysis_view -name av_max2 -constraint_mode PMmac2 -delay_corner av_max2_dc
create_analysis_view -name av_max3 -constraint_mode PMmacon -delay_corner av_max3_dc
create_analysis_view -name av_max4 -constraint_mode PMmacoff -delay_corner av_max4_dc
set_analysis_view -setup [list av_max1 av_max2 av_max3 av_max4] -hold [list av_max1 av_max2 av_max3 av_max4]
