-define UPF \
-lps_1801 ./tb_top.upf \
-lps_verbose 3 \
-gui -access rwc \
tb.v ../RTL/top.v \
+tcl+run.tcl
