
module kgp_new_sub(A, B, S, Bout);

input [7:0] A, B;
output [7:0] S;
output Bout;

wire Cout;

// Using KGP adder for subtraction
kgp m1(A, ~B, 1'b1, S, Cout);

// Borrow = NOT Carry
assign Bout = ~Cout;

endmodule