
module bit8_log_rightshifter(input [7:0] A, input [2:0] S, output [7:0] Y);
    wire [7:0] w1, w2;

    mux2_to_1 m11(A[0], A[1], S[0], w1[0]);
    mux2_to_1 m12(A[1], A[2], S[0], w1[1]);
    mux2_to_1 m13(A[2], A[3], S[0], w1[2]);
    mux2_to_1 m14(A[3], A[4], S[0], w1[3]);
    mux2_to_1 m15(A[4], A[5], S[0], w1[4]);
    mux2_to_1 m16(A[5], A[6], S[0], w1[5]);
    mux2_to_1 m17(A[6], A[7], S[0], w1[6]);
    mux2_to_1 m18(A[7], 1'b0, S[0], w1[7]);

    mux2_to_1 m21(w1[0], w1[2], S[1], w2[0]);
    mux2_to_1 m22(w1[1], w1[3], S[1], w2[1]);
    mux2_to_1 m23(w1[2], w1[4], S[1], w2[2]);
    mux2_to_1 m24(w1[3], w1[5], S[1], w2[3]);
    mux2_to_1 m25(w1[4], w1[6], S[1], w2[4]);
    mux2_to_1 m26(w1[5], w1[7], S[1], w2[5]);
    mux2_to_1 m27(w1[6], 1'b0, S[1], w2[6]);
    mux2_to_1 m28(w1[7], 1'b0, S[1], w2[7]);

    mux2_to_1 m31(w2[0], w2[4], S[2], Y[0]);
    mux2_to_1 m32(w2[1], w2[5], S[2], Y[1]);
    mux2_to_1 m33(w2[2], w2[6], S[2], Y[2]);
    mux2_to_1 m34(w2[3], w2[7], S[2], Y[3]);
    mux2_to_1 m35(w2[4], 1'b0, S[2], Y[4]);
    mux2_to_1 m36(w2[5], 1'b0, S[2], Y[5]);
    mux2_to_1 m37(w2[6], 1'b0, S[2], Y[6]);
    mux2_to_1 m38(w2[7], 1'b0, S[2], Y[7]);
endmodule