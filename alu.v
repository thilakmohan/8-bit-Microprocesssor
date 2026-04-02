`include "kgp.v"
`include "kgp_new_sub.v"
`include "Wallace_tree.v"
`include "main_division.v"
`include "mux4_to_1.v"
`include "bit8_log_leftshifter.v"
`include "bit8_log_rightshifter.v"
`include "mux2_to_1.v"
`include "mux_2_to_1_8bit.v"

module alu(

input [5:0] opcode,
input [7:0] A,
input [7:0] B,
output reg [7:0] result,
output reg Cout

);

// -------- Internal Wires --------
wire [7:0] add_out, sub_out;
wire [7:0] mul_out;
wire [7:0] quotient, remainder;
wire [7:0] lshift_out, rshift_out;

wire Cout_add, Cout_sub;

// -------- Module Instantiations --------

// ADD (KGP)
kgp add1(A, B, 1'b0, add_out, Cout_add);

// SUB (KGP Subtractor)
kgp_new_sub sub1(A, B, sub_out, Cout_sub);

// MUL (Wallace Tree)
wire [15:0] mul_full;
Wallace_tree mul1(A, B, mul_full);
assign mul_out = mul_full[7:0];   // lower 8 bits

// DIV (Quotient + Remainder)
main_division div1(A, B[6:0], quotient, remainder);

// SHIFT LEFT
bit8_log_leftshifter lsh1(A,lshift_out, B[2:0]);

// SHIFT RIGHT
bit8_log_rightshifter rsh1(A, B[2:0],rshift_out);

// -------- ALU Logic --------
always @(*) begin

    // Default values (important)
    result = 8'b0;
    Cout   = 1'b0;

    case(opcode)

    // -------- Arithmetic --------
    6'b000100: begin // ADD
        result = add_out;
        Cout   = Cout_add;
    end

    6'b000101: begin // SUB
        result = sub_out;
        Cout   = Cout_sub;
    end

    6'b000110: result = -A;   // NEG

    6'b000111: result = mul_out;   // MUL

    6'b001000: begin // DIV
        if (B == 0)
            result = 8'b0;      // safe handling
        else
            result = quotient;
    end

    6'b010001: result = remainder;  // MOD (extra useful)

    // -------- Logic --------
    6'b001001: result = A | B;          // OR
    6'b001010: result = A ^ B;          // XOR
    6'b001011: result = ~(A & B);       // NAND
    6'b001100: result = ~(A | B);       // NOR
    6'b001101: result = ~(A ^ B);       // XNOR
    6'b001110: result = ~A;             // NOT

    // -------- Shift --------
    6'b001111: result = lshift_out;     // LSHIFT
    6'b010000: result = rshift_out;     // RSHIFT

    // -------- Default --------
    default: begin
        result = 8'b0;
        Cout   = 1'b0;
    end

    endcase
end

endmodule