`timescale 1ns/1ps

module tb_fir_n;

  parameter TAPS = 6;
  parameter WIDTH = 4;
  parameter OUT_WIDTH = 2*WIDTH + TAPS;

  reg Clk;
  reg [WIDTH-1:0] Xin;
  reg [WIDTH-1:0] H [0:TAPS-1];
  wire [OUT_WIDTH-1:0] Yout;

  fir_n #(.TAPS(TAPS), .WIDTH(WIDTH)) dut (
    .Clk(Clk),
    .Xin(Xin),
    .H(H),
    .Yout(Yout)
  );

  initial Clk = 0;
  always #5 Clk = ~Clk; 

  initial begin
    $display("FIR Filter Testbench - 6 Taps");
    $dumpfile("fir_n_tb.vcd");
    $dumpvars(1, fir_n_tb);
	$monitor("time=%0t Xin=%d => Yout=%d", $time, Xin, Yout);
    
    H[0] = 4'd1;
    H[1] = 4'd2;
    H[2] = 4'd10;
    H[3] = 4'd4;
    H[4] = 4'd5;
    H[5] = 4'd6;

    Xin = 0;
    #6000 Xin = 4'd3;
    #10 Xin = 4'd1;
    #10 Xin = 4'd4;
    #10 Xin = 4'd2;
    #10 Xin = 4'd0;
    #10 Xin = 4'd1;
    #10 Xin = 4'd2;
    #10 Xin = 4'd3;
    #10 Xin = 4'd1;
    #10 Xin = 4'd0;

    #50 $finish;
  end
endmodule
