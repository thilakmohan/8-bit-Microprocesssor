module bit8_log_leftshifter(ip,op,s);
input[7:0] ip;
input[2:0] s;
output[7:0] op;
wire[7:0] w,w1;

mux2_to_1 M11(ip[0],1'b0,s[0],w[0]);
mux2_to_1 M12(ip[1],ip[0],s[0],w[1]);
mux2_to_1 M13(ip[2],ip[1],s[0],w[2]);
mux2_to_1 M14(ip[3],ip[2],s[0],w[3]);
mux2_to_1 M15(ip[4],ip[3],s[0],w[4]);
mux2_to_1 M16(ip[5],ip[4],s[0],w[5]);
mux2_to_1 M17(ip[6],ip[5],s[0],w[6]);
mux2_to_1 M18(ip[7],ip[6],s[0],w[7]);

mux2_to_1 M21(w[0],1'b0,s[1],w1[0]);
mux2_to_1 M22(w[1],1'b0,s[1],w1[1]);
mux2_to_1 M23(w[2],w[0],s[1],w1[2]);
mux2_to_1 M24(w[3],w[1],s[1],w1[3]);
mux2_to_1 M25(w[4],w[2],s[1],w1[4]);
mux2_to_1 M26(w[5],w[3],s[1],w1[5]);
mux2_to_1 M27(w[6],w[4],s[1],w1[6]);
mux2_to_1 M28(w[7],w[5],s[1],w1[7]);

mux2_to_1 M31(w1[0],1'b0,s[2],op[0]);
mux2_to_1 M32(w1[1],1'b0,s[2],op[1]);
mux2_to_1 M33(w1[2],1'b0,s[2],op[2]);
mux2_to_1 M34(w1[3],1'b0,s[2],op[3]);
mux2_to_1 M35(w1[4],w1[0],s[2],op[4]);
mux2_to_1 M36(w1[5],w1[1],s[2],op[5]);
mux2_to_1 M37(w1[6],w1[2],s[2],op[6]);
mux2_to_1 M38(w1[7],w1[3],s[2],op[7]);
endmodule