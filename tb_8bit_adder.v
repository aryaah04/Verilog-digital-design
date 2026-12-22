`timescale 1ns/1ps
module tb_8bit_adder;
  reg[7:0] in1,in2;
  reg cin;
  wire[7:0] sum;
  wire cout;
  eight_bit_adder dut(.sum(sum),.cout(cout),.in1(in1),.in2(in2),.cin(cin));
  initial begin
    $dumpfile("eight_adder.vcd");
    $dumpvars(0,tb_8bit_adder);
    $monitor("t=%0t in1=%h in2=%h cin=%b -> cout=%b sum=%h",$time,in1,in2,cin,cout,sum);
    in1=8'h12;in2=8'h34;cin=1'b0;
    #25;
    in1=8'hff;in2=8'h01;cin=1'b0;
    #25;
    in1=8'haa;in2=8'h55;cin=1'b1;
    #25;
    $finish;
  end
endmodule