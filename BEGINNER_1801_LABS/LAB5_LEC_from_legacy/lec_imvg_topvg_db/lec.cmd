REAd IMplementation Information fv/top -golden lec_imvg -revised topvg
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
REAd DEsign -verilog95 -golden -lastmod -noelab lec_im.vg
ELAborate DEsign -golden -root top
REAd DEsign -verilog95 -revised -lastmod -noelab top.vg
ELAborate DEsign -revised -root top
REAd POwer Intent -1801 -golden ../1801/top.upf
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
EXIt
