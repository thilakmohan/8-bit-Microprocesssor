module mux2_to_1(
    input A,
    input B,
    input sel,
    output O
);

assign O = sel ? B : A;

endmodule