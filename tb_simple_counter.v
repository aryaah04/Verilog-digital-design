`timescale 1ns/1ps
module tb_simple_counter;
  reg clk,rst;
  wire[31:0] count;
  simple_counter dut(.clk(clk),.rst(rst),.count(count));
  initial clk=0;
  always #5 clk=~clk;
  initial begin
    $dumpfile("async_counter.vcd");
    $dumpvars(0,tb_simple_counter);
    $monitor("t=%0t rst=%b count=%0d",$time,rst,count);
    rst=1'b1;
    #3 rst=1'b0;
    #37;
    rst=1'b1;
    #2 rst=1'b0;
    #20 $finish;
  end
endmodule