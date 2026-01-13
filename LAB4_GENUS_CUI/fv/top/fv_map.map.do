
//input ports
add mapped point clk clk -type PI PI
add mapped point reset reset -type PI PI
add mapped point pso1 pso1 -type PI PI
add mapped point pso2 pso2 -type PI PI
add mapped point iso1_n iso1_n -type PI PI
add mapped point iso2_n iso2_n -type PI PI
add mapped point restore1 restore1 -type PI PI
add mapped point restore2 restore2 -type PI PI

//output ports
add mapped point out1 out1 -type PO PO

//inout ports




//Sequential Pins
add mapped point inst1/count[3]/q inst1/count_reg[3]/Q -type DFF DFF
add mapped point inst1/count[2]/q inst1/count_reg[2]/Q -type DFF DFF
add mapped point inst1/count[1]/q inst1/count_reg[1]/Q -type DFF DFF
add mapped point inst1/count[0]/q inst1/count_reg[0]/Q -type DFF DFF
add mapped point inst2/count[2]/q inst2/count_reg[2]/Q -type DFF DFF
add mapped point inst2/count[1]/q inst2/count_reg[1]/Q -type DFF DFF
add mapped point inst2/count[0]/q inst2/count_reg[0]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
