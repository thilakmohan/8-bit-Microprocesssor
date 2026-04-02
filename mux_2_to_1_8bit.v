module mux_2_to_1_8bit(
    input [7:0] A,
    input [7:0] B,
    input sel,
    output [7:0] O
);

assign O = sel ? B : A;

endmodule