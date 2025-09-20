
module fir_n #(
    parameter TAPS = 3,          
    parameter WIDTH = 4           
)(
    input wire Clk,
    input wire [WIDTH-1:0] Xin,
    input wire [WIDTH-1:0] H [0:TAPS-1],
    output reg [2*WIDTH+TAPS-1:0] Yout
);
    reg [WIDTH-1:0] Xreg [0:TAPS-1];
    wire [2*WIDTH-1:0] products [0:TAPS-1];

    
    generate
        genvar j;
        for (j = 0; j < TAPS; j = j + 1) begin : MULT_LOOP
            braun_multiplier mul (
                .a(Xreg[j]),
                .b(H[j]),
              .prod(products[j]) //yahan product ho raha hai
            );
        end
    endgenerate
	
  	integer i;
    always @(posedge Clk) begin
        for (i = TAPS-1; i > 0; i = i - 1)
          Xreg[i] <= Xreg[i-1]; //yahan shifting hai
        Xreg[0] <= Xin;
        Yout = 0;
        for (i = 0; i < TAPS; i = i + 1)
          Yout = Yout + products[i]; //yahan accumulation
    end
endmodule
