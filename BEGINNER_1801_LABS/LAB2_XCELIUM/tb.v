module tb;

  reg clk, reset; 
  reg pso1, pso2, iso1_n, iso2_n, restore1, restore2;
  wire out1;


  top top_inst (.clk(clk), .reset(reset), 
                .pso1(pso1), .pso2(pso2),
                .iso1_n(iso1_n), .iso2_n(iso2_n),
                .restore1(restore1), .restore2(restore2),
                .out1(out1));

  initial
    begin
      $dumpfile("test.vcd");
      $dumpvars(0, tb);
      $supply_on("tb.top_inst.VSS",0.0);  
      $supply_on("tb.top_inst.VDD",1.08);  
      $supply_on("tb.top_inst.VDDm",0.9);  
      pso1=1'b0;
      pso2=1'b0;
      iso1_n=1'b1;
      iso2_n=1'b1;
      restore1=1'b0;
      restore2=1'b0;

      reset=1'b1;
      #100
      reset=1'b0;

      #500

      // shut off PD1
      iso1_n=1'b0;
      #100
      restore1=1'b1;
      #100
      pso1=1'b1;
      #500

      // turn on PD1
      pso1=1'b0;
      #100
      restore1=1'b0;
      #100
      iso1_n=1'b1;
      #500

      // shut off PD2
      iso2_n=1'b0;
      #100
      restore2=1'b1;
      #100
      pso2=1'b1;
      #500

      // turn on PD2
      pso2=1'b0;
      #100
      restore2=1'b0;
      #100
      iso2_n=1'b1;
      #500

      $finish;
    end
   
  initial 
    begin
      clk=1'b0;
      forever #3.5 clk = ! clk;    
    end
   
endmodule
