`include "CSA.V"
`include "cla_16bit.v"

module Wallace_tree(A,B,Product);

input [7:0]A;
input [7:0]B;
wire [15:0]P0;
wire [15:0]P1;
wire [15:0]P2;
wire [15:0]P3;
wire [15:0]P4;
wire [15:0]P5;
wire [15:0]P6;
wire [15:0]P7;
output [15:0]Product;

assign P0=({8{B[0]}}&A)<<0;
assign P1=({8{B[1]}}&A)<<1;
assign P2=({8{B[2]}}&A)<<2;
assign P3=({8{B[3]}}&A)<<3;
assign P4=({8{B[4]}}&A)<<4;
assign P5=({8{B[5]}}&A)<<5;
assign P6=({8{B[6]}}&A)<<6;
assign P7=({8{B[7]}}&A)<<7;

wire [15:0]Sum1;
wire [15:0]Carry1;
wire [15:0]Sum2;
wire [15:0]Carry2;

CSA M1(P0,P1,P2,Sum1,Carry1);
CSA M2(P3,P4,P5,Sum2,Carry2);

wire [15:0]Sum3;
wire [15:0]Carry3;
wire [15:0]Sum4;
wire [15:0]Carry4;

CSA M5(Sum1,Carry1,Sum2,Sum3,Carry3);
CSA M3(Carry2,P6,P7,Sum4,Carry4);

wire [15:0]Sum5;
wire [15:0]Carry5;
wire [15:0]Sum6;
wire [15:0]Carry6;

CSA S1(Sum3,Carry3,Sum4,Sum5,Carry5);
CSA S2(Sum5,Carry5,Carry4,Sum6,Carry6);

cla_16bit final_adder(Sum6,Carry6,1'b0,Product,Cout);
endmodule