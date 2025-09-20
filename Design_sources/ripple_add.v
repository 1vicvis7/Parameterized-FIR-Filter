module ripple_ca(input [7:0]A,B, output [7:0]Sum, output Cout);
  wire [7:1]carry;
  full_add FA0(.A(A[0]),.B(B[0]),.cin(1'b0),.sum(Sum[0]),.cout(carry[1]));
  full_add FA[6:1](.A(A[6:1]),.B(B[6:1]),.cin(carry[6:1]),.sum(Sum[6:1]),.cout(carry[7:2]));
  full_add FA7(.A(A[7]),.B(B[7]),.cin(carry[7]),.sum(Sum[7]),.cout(Cout));
  
endmodule