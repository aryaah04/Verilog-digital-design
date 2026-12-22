`timescale 1ns/1ps
module tb_simple_counter_sync;
reg clk,rst;
wire [31:0] count;
simple_counter dut(.clk(clk),.rst(rst),.count(count));
initial clk=0;
always #5 clk=~clk;
initial begin
  $dumpfile("sync_counter.vcd");
  $dumpvars(0,tb_simple_counter_sync);
  $monitor("t=%0t rst=%b count=%0d",$time,rst,count);
  rst=1'b1;
  #12 rst=1'b0;
  #30;
  rst=1'b1;
  #10 rst=1'b0;
  #20 $finish;
end
endmodule