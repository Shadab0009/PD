module counter5 (clk, reset, count);
  input clk, reset; 
  output [4:0] count;

  reg [4:0] count;

  always @(posedge clk or posedge reset)
  begin
    if (reset)
      count <= 5'b00000;
    else
      count <= count + 1;
  end

endmodule

module top (clk, reset, pso1, pso2, iso1_n, iso2_n, restore1, restore2, out1);
  input clk, reset, pso1, pso2, iso1_n, iso2_n, restore1, restore2;
  output out1;

  wire [4:0] count1, count2;

  counter5 inst1(.clk(clk), .reset(reset), .count(count1));
  counter5 inst2(.clk(clk), .reset(reset), .count(count2));

  assign out1 = count1[3] && count2[2];

endmodule
