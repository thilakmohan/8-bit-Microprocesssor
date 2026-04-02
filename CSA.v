module CSA(
    input [15:0] in1,
    input [15:0] in2,
    input [15:0] in3,
    output [15:0] sum,
    output [15:0] carry
);
    assign sum = in1 ^ in2 ^ in3;
    assign carry = ((in1 & in2) | (in2 & in3) | (in1 & in3)) << 1;
endmodule