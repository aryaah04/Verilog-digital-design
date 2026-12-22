`timescale 1ns/1ps
module tb_sr_latch;
reg S,R;
wire Q,Qbar;
sr_latch LAT(Q,Qbar,S,R);
initial begin
  $dumpfile("sr_latch.vcd");
  $dumpvars(0,tb_sr_latch);
  $monitor($time,"S=%b R=%b Q=%b",S,R,Q,Qbar);
  S=1'b1;R=1'b1;//Hold(initial state unknown)
  #5 S=1'b0;R=1'b1;//Reset
  #5 S=1'b1;R=1'b1;//Hold
  #5 S=1'b1;R=1'b0;//Set
  #5 S=1'b1;R=1'b1;//Hold
  #5 S=1'b0;R=1'b0;//Forbidden
  #5 S=1'b1;R=1'b1;//Release forbidden condition
  #5 $finish;
end
endmodule