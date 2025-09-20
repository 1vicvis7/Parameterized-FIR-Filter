`timescale 1ns/1ps
module tb_braun;
  reg [3:0] A,B;
  wire [7:0] prod;
  braun_multiplier dut(.a(A),.b(B),.prod(prod));
  
  initial begin
    $display("Braun Multiplier");
    $dumpfile("braun_tb.vcd");
    $dumpvars(1,braun_tb);
    $monitor("time=%0t A=%h(%d) B=%h(%d)  Prod=%h(%d)", $time,A,A,B,B,prod,prod);
    #0  A= 4'b0000; B= 4'b0001;
    #10 A= 4'b0001; B= 4'b0010;
    #10 A= 4'b0101; B= 4'b0110;
    #10 A= 4'b0111; B= 4'b1010;
    #10 A= 4'b1111; B= 4'b1111;
    #10
      $finish();
    end
endmodule