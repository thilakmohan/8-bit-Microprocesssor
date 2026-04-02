module fetch_unit(
    input clk,
    input reset,
    input load,                  // load program mode
    input [31:0] instr_in,       // instruction input (for loading)
    input [5:0] addr_instruction,         // address for loading

    output [31:0] instr_out,     // fetched instruction
    output [5:0] pc              // program counter
);

reg [31:0] instruction_memory [0:63];
reg [5:0] pc_reg;

assign pc = pc_reg;

assign instr_out = instruction_memory[pc_reg];


// -------- PC Logic --------
always @(posedge clk or posedge reset)
begin
    if (reset)
        pc_reg <= 6'd0;
    else if (!load)              // only increment during execution
        pc_reg <= pc_reg + 1;
end


// -------- Program Loading --------
always @(posedge clk)
begin
    if (load)
        instruction_memory[addr_instruction] <= instr_in;   // load using addr_in
end

endmodule