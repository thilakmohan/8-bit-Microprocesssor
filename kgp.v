module kgp(A,B,Cin,S,Cout);

input [7:0] A;
input [7:0] B;
input Cin;
wire [17:0] kgp;
wire [15:0] kgp1;
wire [15:0] kgp2;
wire [15:0] kgp3;
wire [7:0] kgp4;
output[7:0] S;  
output Cout;

assign kgp[1:0] = (Cin) ? 2'b11 : 2'b00;
assign kgp[3:2] = {A[0], B[0]};
assign kgp[5:4] = {A[1], B[1]};
assign kgp[7:6] = {A[2], B[2]};
assign kgp[9:8] = {A[3], B[3]};
assign kgp[11:10] = {A[4], B[4]};
assign kgp[13:12] = {A[5], B[5]};
assign kgp[15:14] = {A[6], B[6]};
assign kgp[17:16] = {A[7], B[7]};

//1st Stage
assign kgp1[1:0] = kgp[1:0];
mux4_to_1 M11(2'b00,kgp[1:0],kgp[1:0],2'b11,kgp1[3:2],kgp[3:2]);
mux4_to_1 M12(2'b00,kgp[3:2],kgp[3:2],2'b11,kgp1[5:4],kgp[5:4]);
mux4_to_1 M13(2'b00,kgp[5:4],kgp[5:4],2'b11,kgp1[7:6],kgp[7:6]);
mux4_to_1 M14(2'b00,kgp[7:6],kgp[7:6],2'b11,kgp1[9:8],kgp[9:8]);
mux4_to_1 M15(2'b00,kgp[9:8],kgp[9:8],2'b11,kgp1[11:10],kgp[11:10]);
mux4_to_1 M16(2'b00,kgp[11:10],kgp[11:10],2'b11,kgp1[13:12],kgp[13:12]);
mux4_to_1 M17(2'b00,kgp[13:12],kgp[13:12],2'b11,kgp1[15:14],kgp[15:14]);

//2nd Stage
assign kgp2[1:0]=kgp1[1:0];
assign kgp2[3:2]=kgp1[3:2];
mux4_to_1 M22(2'b00,kgp1[1:0],kgp1[1:0],2'b11,kgp2[5:4],kgp1[5:4]);
mux4_to_1 M23(2'b00,kgp1[3:2],kgp1[3:2],2'b11,kgp2[7:6],kgp1[7:6]);
mux4_to_1 M24(2'b00,kgp1[5:4],kgp1[5:4],2'b11,kgp2[9:8],kgp1[9:8]);
mux4_to_1 M25(2'b00,kgp1[7:6],kgp1[7:6],2'b11,kgp2[11:10],kgp1[11:10]);
mux4_to_1 M26(2'b00,kgp1[9:8],kgp1[9:8],2'b11,kgp2[13:12],kgp1[13:12]);
mux4_to_1 M27(2'b00,kgp1[11:10],kgp1[11:10],2'b11,kgp2[15:14],kgp1[15:14]);

//3rd Stage
assign kgp3[1:0]=kgp2[1:0];
assign kgp3[3:2]=kgp2[3:2];
assign kgp3[5:4]=kgp2[5:4];
assign kgp3[7:6]=kgp2[7:6];
mux4_to_1 M34(2'b00,kgp2[1:0],kgp2[1:0],2'b11,kgp3[9:8],kgp2[9:8]);
mux4_to_1 M35(2'b00,kgp2[3:2],kgp2[3:2],2'b11,kgp3[11:10],kgp2[11:10]);
mux4_to_1 M36(2'b00,kgp2[5:4],kgp2[5:4],2'b11,kgp3[13:12],kgp2[13:12]);
mux4_to_1 M37(2'b00,kgp2[7:6],kgp2[7:6],2'b11,kgp3[15:14],kgp2[15:14]);

//converting two bit to 1 bit
assign kgp4[0] = kgp3[1];
assign kgp4[1] = kgp3[2];
assign kgp4[2] = kgp3[4];
assign kgp4[3] = kgp3[6];
assign kgp4[4] = kgp3[8];
assign kgp4[5] = kgp3[10];
assign kgp4[6] = kgp3[12];
assign kgp4[7] = kgp3[14];

//carry
assign Cout = (kgp[17:16] == 2'b11) ? 1'b1 :(kgp[17:16] == 2'b00) ? 1'b0 :kgp4[7];

//operation
assign S[0]=A[0]^B[0]^kgp4[0];
assign S[1]=A[1]^B[1]^kgp4[1];
assign S[2]=A[2]^B[2]^kgp4[2];
assign S[3]=A[3]^B[3]^kgp4[3];
assign S[4]=A[4]^B[4]^kgp4[4];
assign S[5]=A[5]^B[5]^kgp4[5];
assign S[6]=A[6]^B[6]^kgp4[6];
assign S[7]=A[7]^B[7]^kgp4[7];

endmodule




