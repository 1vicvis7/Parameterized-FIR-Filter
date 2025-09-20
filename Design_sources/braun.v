module braun_multiplier(input [3:0] a,input [3:0] b, output [7:0]prod);
  wire prod_buf[14:0];
  wire carry_buf[10:0];
  wire sum_buf[5:0];
	
  and a1(prod[0], a[0], b[0]); //a0b0
  and a2(prod_buf[0], a[1], b[0]); //a1b0
  and a3(prod_buf[1], a[0], b[1]); //a0b1
  and a4(prod_buf[2], a[1], b[1]); //a1b1
  and a5(prod_buf[3], a[2], b[0]); //a2b0
  and a6(prod_buf[4], a[0], b[2]); //a0b2
  and a7(prod_buf[5], a[3], b[0]); //a3b0
  and a8(prod_buf[6], a[2], b[1]); //a2b1
  and a9(prod_buf[7], a[1], b[2]); //a1b2
  and a10(prod_buf[8],  a[0], b[3]); //a0b3
  and a11(prod_buf[9],  a[3], b[1]); //a3b1
  and a12(prod_buf[10], a[2], b[2]); //a2b2
  and a13(prod_buf[11], a[1], b[3]); //a1b3
  and a14(prod_buf[12], a[3], b[2]); //a3b2
  and a15(prod_buf[13], a[2], b[3]); //a2b3
  and a16(prod_buf[14], a[3], b[3]); //a3b3
  
  full_add f1(.A(prod_buf[1]),.B(prod_buf[0]),.cin(1'b0),.sum(prod[1]),.cout(carry_buf[0]));
  
  full_add f2(.A(prod_buf[2]),.B(prod_buf[3]),.cin(carry_buf[0]),.sum(sum_buf[0]),.cout(carry_buf[1]));
  full_add f3(.A(prod_buf[4]),.B(sum_buf[0]),.cin(1'b0),.sum(prod[2]),.cout(carry_buf[2]));
  
  full_add f4(.A(prod_buf[6]),.B(prod_buf[5]),.cin(carry_buf[1]),.sum(sum_buf[1]),.cout(carry_buf[3]));
  full_add f5(.A(prod_buf[7]),.B(sum_buf[1]),.cin(carry_buf[2]),.sum(sum_buf[2]),.cout(carry_buf[4]));
  full_add f6(.A(prod_buf[8]),.B(sum_buf[2]),.cin(1'b0),.sum(prod[3]),.cout(carry_buf[5]));
  
  full_add f7(.A(prod_buf[9]),.B(carry_buf[3]),.cin(carry_buf[4]),.sum(sum_buf[3]),.cout(carry_buf[6]));
  full_add f8(.A(prod_buf[10]),.B(sum_buf[3]),.cin(carry_buf[5]),.sum(sum_buf[4]),.cout(carry_buf[7]));
  full_add f9(.A(prod_buf[11]),.B(sum_buf[4]),.cin(1'b0),.sum(prod[4]),.cout(carry_buf[8]));
  
  full_add f10(.A(prod_buf[12]),.B(carry_buf[6]),.cin(carry_buf[7]),.sum(sum_buf[5]),.cout(carry_buf[9]));
  full_add f11(.A(prod_buf[13]),.B(sum_buf[5]),.cin(carry_buf[8]),.sum(prod[5]),.cout(carry_buf[10]));
  
  full_add f12(.A(carry_buf[9]),.B(prod_buf[14]),.cin(carry_buf[10]),.sum(prod[6]),.cout(prod[7]));
endmodule