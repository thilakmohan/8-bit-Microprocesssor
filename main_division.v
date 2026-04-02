`include "stage.v"
module main_division(input[7:0] QQ,input [6:0] Di,output [7:0] Q_out,output[7:0] remainder);
wire [7:0] AA;
wire [7:0] M;
assign AA = 8'd0;
assign M ={1'b0,Di[6:0]};

wire [7:0] AA0,QQ0;
wire [7:0] AA1,QQ1;
wire [7:0] AA2,QQ2;
wire [7:0] AA3,QQ3;
wire [7:0] AA4,QQ4;
wire [7:0] AA5,QQ5;
wire [7:0] AA6,QQ6;
wire [7:0] AA7,QQ7;

stage s0(AA[7:0],QQ[7:0],M[7:0],AA0[7:0],QQ0[7:0]);
stage s1(AA0[7:0],QQ0[7:0],M[7:0],AA1[7:0],QQ1[7:0]);
stage s2(AA1[7:0],QQ1[7:0],M[7:0],AA2[7:0],QQ2[7:0]);
stage s3(AA2[7:0],QQ2[7:0],M[7:0],AA3[7:0],QQ3[7:0]);
stage s4(AA3[7:0],QQ3[7:0],M[7:0],AA4[7:0],QQ4[7:0]);
stage s5(AA4[7:0],QQ4[7:0],M[7:0],AA5[7:0],QQ5[7:0]);
stage s7(AA5[7:0],QQ5[7:0],M[7:0],AA6[7:0],QQ6[7:0]);
stage s8(AA6[7:0],QQ6[7:0],M[7:0],AA7[7:0],QQ7[7:0]);
assign Q_out[7:0] = QQ7[7:0];

wire[7:0] I1;
wire cout;
kgp k1(M[7:0],AA7[7:0],1'b0,I1[7:0],cout);
mux_2_to_1_8bit M1(I1[7:0],AA7[7:0],AA7[7],remainder[7:0]);

endmodule



