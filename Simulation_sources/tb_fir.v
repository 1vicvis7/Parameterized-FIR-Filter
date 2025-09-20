`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 20:09:33
// Design Name: 
// Module Name: tb_fir
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns/1ps
module tb_fir;
  reg [3:0] Xin, H0, H1, H2;
  reg Clk;
  wire [7:0] Yout;
  fir dut(.Clk(Clk), .Xin(Xin),.H0(H0), .H1(H1),.H2(H2), .Yout(Yout));
  initial Clk = 0;
  always #5 Clk= ~Clk;
  
  initial begin
    $display("Fir Filter");
    $dumpfile("fir_tb.vcd");
    $dumpvars(1,tb_fir);
    $monitor("time=%0t  H0=%d H1=%d H2=%d Xin=%d Yout=%d", $time,H0, H1, H2, Xin,Yout);
        #0  H0 = 4'b1010; H1 = 4'b1011; H2 = 4'b1101; Xin = 4'd0;
        #40 Xin = 4'd3;
        #10 Xin = 4'd1;
        #10 Xin = 4'd1;
        #10 Xin = 4'd2;
        #10 Xin = 4'd5;
    	#40
      $finish();
    end
endmodule
