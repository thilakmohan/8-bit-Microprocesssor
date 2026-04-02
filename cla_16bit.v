module cla_16bit( input [15:0]A, input [15:0]B, input Cin,output [15:0]Sum,output Cout);
wire [7:0] sum_lower,sum_upper_0,sum_upper_1;
wire c_lower,c_upper_0,c_upper_1;
kgp lower8(.A(A[7:0]),.B(B[7:0]),.Cin(Cin),.S(sum_lower),.Cout(c_lower));
kgp upper8_0(.A(A[15:8]),.B(B[15:8]),.Cin(1'b0),.S(sum_upper_0),.Cout(c_upper_0));
kgp upper8_1(.A(A[15:8]),.B(B[15:8]),.Cin(1'b1),.S(sum_upper_1),.Cout(c_upper_1));
assign Sum[7:0]=sum_lower;
assign Sum[15:8]=(c_lower)? sum_upper_1 : sum_upper_0;
assign Cout=(c_lower) ? c_upper_1 : c_upper_0;
endmodule