REAd IMplementation Information fv/top -golden fv_map -revised lec_imvg
SET PARAllel Option -threads 4 -norelease_license
SET COmpare Options -threads 4
SET LOwpower Option -native_1801
SET LOwpower Option -golden_analysis_style post_synthesis
SET LOwpower Option -revised_analysis_style post_synthesis
SET UNDEfined Cell black_box -noascend -both
ADD SEarch Path . /icd/flow/GENUS/GENUS19.10/19.10-p001_1/tools.lnx86/lib/tech -library -both
REAd LIbrary -liberty -both -lp all /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v2_extvdd1v2.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v2_extvdd1v0.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v2.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v0_extvdd1v2.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v0_extvdd1v0.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v0.lib
REAd DEsign -verilog95 -golden -lastmod -noelab fv/top/fv_map.v.gz
ELAborate DEsign -golden -root top
REAd DEsign -verilog95 -revised -lastmod -noelab lec_im.vg
ELAborate DEsign -revised -root top
REAd POwer Intent -1801 -golden fv/top/fv_map.upf
REAd POwer Intent -1801 -revised ../1801/top.upf
REPort DEsign Data
REPort BLack Box
SET FLatten Model -seq_constant
SET FLatten Model -seq_constant_x_to 0
SET FLatten Model -nodff_to_dlat_zero
SET FLatten Model -nodff_to_dlat_feedback
SET FLatten Model -hier_seq_merge
SET ANalyze Option -auto
SET SYstem Mode lec
REPort UNmapped Points -summary
REPort UNmapped Points -notmapped
ADD COmpared Points -all
COMpare
REPort COmpare Data -class nonequivalent -class abort -class notcompared
REPort VErification -verbose
REPort STatistics
WRIte VErification Information
REPort VErification Information
REPort VErification
RESET
SET VErification Information rtl_fv_map_db
REAd IMplementation Information fv/top -revised fv_map
SET PARAllel Option -threads 4 -norelease_license
SET COmpare Options -threads 4
SET LOwpower Option -native_1801
SET LOwpower Option -golden_analysis_style pre_synthesis
SET LOwpower Option -revised_analysis_style post_synthesis
SET UNDEfined Cell black_box -noascend -both
ADD SEarch Path . /icd/flow/GENUS/GENUS19.10/19.10-p001_1/tools.lnx86/lib/tech -library -both
REAd LIbrary -liberty -both -lp all /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v2_extvdd1v2.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v2_extvdd1v0.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v2.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v0_extvdd1v2.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v0_extvdd1v0.lib\
   /home/shadab/PhysicalDesign-RAKs/Genus/Beginners_1801_RAK/Beginners_1801_RAK/BEGINNER_1801_LABS/LAB4_GENUS_LEGACY/../LIBS/lib/slow_vdd1v0.lib
SET UNDRiven Signal 0 -golden
SET NAming Style rc -golden
SET NAming Rule %s[%d] -instance_array -golden
SET NAming Rule %s_reg -register -golden
SET NAming Rule %L.%s %L[%d].%s %s -instance -golden
SET NAming Rule %L.%s %L[%d].%s %s -variable -golden
SET HDl Options -const_port_extend
SET HDl Options -VERILOG_INCLUDE_DIR incdir:sep:src:cwd
ADD SEarch Path . -design -golden
REAd DEsign -define SYNTHESIS -merge bbox -golden -lastmod -noelab -verilog2k ../RTL/top.v
ELAborate DEsign -golden -root top -rootonly
REAd DEsign -verilog95 -revised -lastmod -noelab fv/top/fv_map.v.gz
ELAborate DEsign -revised -root top
UNIQuify -all -nolib -golden
REAd POwer Intent -insert_isolation -1801 -golden ../1801/top.upf
REAd POwer Intent -1801 -revised fv/top/fv_map.upf
REPort DEsign Data
REPort BLack Box
SET FLatten Model -seq_constant
SET FLatten Model -seq_constant_x_to 0
SET FLatten Model -nodff_to_dlat_zero
SET FLatten Model -nodff_to_dlat_feedback
SET FLatten Model -hier_seq_merge
SET ANalyze Option -auto
SET SYstem Mode lec
ANAlyze DAtapath -module -verbose
ANAlyze DAtapath -verbose
REPort UNmapped Points -summary
REPort UNmapped Points -notmapped
ADD COmpared Points -all
COMpare
REPort COmpare Data -class nonequivalent -class abort -class notcompared
REPort VErification -verbose
REPort STatistics
WRIte VErification Information
REPort VErification Information
GROUP
EXIt
