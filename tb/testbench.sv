`timescale 1ns/1ps
module testbench;
  logic clk=0, reset=1;
  logic start=0; logic signed [3:0] a,b; wire signed [7:0] product; wire busy,done;
  signed_booth_multiplier dut(.*);
  task tick;
    begin #2; clk=1; #2; clk=0; #2; end
  endtask
  initial begin
    $dumpfile("build/trace.vcd");
    $dumpvars(0,testbench);
    tick;
    reset=0;
    for(integer i=-8;i<8;i++) for(integer j=-8;j<8;j++) begin
 a=i; b=j; start=1; tick; start=0;
 for(integer k=1;k<=4;k++) begin tick;
   if(i==-8 && j==7) $display("ROW %0d %05b %04b %b",k,dut.acc,dut.multiplier,dut.previous);
 end
 if(!done || $signed(product)!=i*j) $fatal;
end
    tick; if(busy!==0 || done!==0) $fatal(1,"Unexpected busy/done after completion");
    $display("CHECK_OK");
    $finish;
  end
endmodule
