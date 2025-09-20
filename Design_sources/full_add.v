module full_add(input A,B,cin, output sum,cout);
assign sum = A^B^cin;
assign cout = (cin&(A^B)) | (A&B);
endmodule