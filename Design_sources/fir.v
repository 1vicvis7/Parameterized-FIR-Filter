`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 20:09:02
// Design Name: 
// Module Name: fir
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




module fir(
    input Clk,
  input [3:0] Xin, // 4-bit yeh input
  input [3:0] H0, H1, H2, // 4-bit yeh filter
  output reg [7:0] Yout // 8-bit yeh output
);
    wire [7:0] M0, M1, M2, add_out1, add_out2;
    wire carry_out1, carry_out2;
    wire [7:0] Q1, Q2;

    braun_multiplier m1 (.a(Xin), .b(H2), .prod(M2));
    braun_multiplier m2 (.a(Xin), .b(H1), .prod(M1));
    braun_multiplier m3 (.a(Xin), .b(H0), .prod(M0));

  ripple_ca r1 (.Sum(add_out1), .Cout(carry_out1), .A(Q1), .B(M1));
  ripple_ca r2 (.Sum(add_out2), .Cout(carry_out2), .A(Q2), .B(M0));

    dff dff1 (.clk(Clk), .d(M2), .q(Q1));
    dff dff2 (.clk(Clk), .d(add_out1), .q(Q2));
    
    always @(posedge Clk) begin
        Yout <= add_out2;
    end

endmodule
