`include "fetch_unit.v"
`include "register_file.v"
`include "decode_unit.v"
`include "alu.v"
`include "data_memory.v"
`include "writeback_unit.v"

module processor(
    // =====================================================
    // INPUTS
    // =====================================================
    input clk,
    input reset,
    input load,
    input [31:0] instr_in,
    input [5:0]  addr_instruction,

    // =====================================================
    // FETCH OUTPUTS
    // =====================================================
    output [31:0] instruction_out,   // Current 32-bit instruction
    output [5:0]  pc_out,            // Current Program Counter value

    // =====================================================
    // DECODE / OPCODE OUTPUTS
    // =====================================================
    output [5:0]  opcode_out,        // 6-bit opcode
    output [4:0]  Rdst_out,          // Destination register address
    output [7:0]  imm_out,           // Immediate value (for MOV imm)
    output [4:0]  Rsrc1_out,         // Source register 1 address
    output [4:0]  Rsrc2_out,         // Source register 2 address
    output [7:0]  mem_addr_store_out,// Memory address for STORE
    output [7:0]  A_out,             // Decoded operand A to ALU
    output [7:0]  B_out,             // Decoded operand B to ALU

    // =====================================================
    // REGISTER FILE OUTPUTS
    // =====================================================
    output [7:0]  reg_data1_out,     // Register file read data 1
    output [7:0]  reg_data2_out,     // Register file read data 2
    output [4:0]  write_reg_out,     // Write-back register address
    output [7:0]  write_data_out,    // Write-back data to register
    output        write_enable_out,  // Register write enable signal

    // =====================================================
    // ALU OUTPUTS
    // =====================================================
    output [7:0]  alu_out,           // ALU 8-bit result
    output        carry_out,         // ALU carry out bit

    // =====================================================
    // MEMORY OUTPUTS
    // =====================================================
    output [7:0]  mem_data_out,      // Data read from data memory
    output [7:0]  mem_addr_out,      // Address sent to data memory
    output        mem_write_out,     // Memory write enable signal
    output [7:0]  mem_data_in_out,   // Data written into data memory

    // =====================================================
    // WRITEBACK OUTPUTS
    // =====================================================
    output [7:0]  wb_data_out        // Final writeback data selected
);

// =====================================================
// FETCH
// =====================================================
wire [31:0] instruction;
wire [5:0]  pc;

fetch_unit FU (
    .clk             (clk),
    .reset           (reset),
    .load            (load),
    .instr_in        (instr_in),
    .addr_instruction(addr_instruction),
    .instr_out       (instruction),
    .pc              (pc)
);

assign instruction_out = instruction;
assign pc_out          = pc;

// =====================================================
// OPCODE & FIELD EXTRACTION
// =====================================================
wire [5:0] opcode         = instruction[31:26];
wire [4:0] Rdst           = instruction[25:21];
wire [7:0] imm            = instruction[7:0];
wire [4:0] Rsrc_mov       = instruction[4:0];
wire [7:0] mem_addr_store = instruction[25:18];
wire [4:0] Rsrc_store     = instruction[4:0];
wire [4:0] Rsrc2          = instruction[9:5];
wire [4:0] Rsrc1          = instruction[4:0];

assign opcode_out         = opcode;
assign Rdst_out           = Rdst;
assign imm_out            = imm;
assign Rsrc1_out          = Rsrc1;
assign Rsrc2_out          = Rsrc2;
assign mem_addr_store_out = mem_addr_store;

// =====================================================
// REGISTER FILE
// =====================================================
wire [7:0] reg_data1, reg_data2;
wire [7:0] write_data;
wire [4:0] write_reg;
reg  write_enable;

reg [4:0] read_addr1, read_addr2;

always @(*) begin
    case(opcode)
        6'b000001: begin          // Register MOV
            read_addr1 = Rsrc_mov;
            read_addr2 = 0;
        end
        6'b000011: begin          // STORE
            read_addr1 = Rsrc_store;
            read_addr2 = 0;
        end
        default: begin
            read_addr1 = Rsrc1;
            read_addr2 = Rsrc2;
        end
    endcase
end

register_file RF (
    .clk         (clk),
    .write_enable(write_enable),
    .read_addr1  (read_addr1),
    .read_addr2  (read_addr2),
    .write_addr  (write_reg),
    .data_in     (write_data),
    .data_out1   (reg_data1),
    .data_out2   (reg_data2)
);

assign reg_data1_out   = reg_data1;
assign reg_data2_out   = reg_data2;
assign write_reg_out   = write_reg;
assign write_data_out  = write_data;
assign write_enable_out = write_enable;

// =====================================================
// DECODE
// =====================================================
wire [7:0] A, B;

decode_unit DU (
    .instruction(instruction),
    .reg_data1  (reg_data1),
    .reg_data2  (reg_data2),
    .A          (A),
    .B          (B)
);

assign A_out = A;
assign B_out = B;

// =====================================================
// ALU
// =====================================================
wire [7:0] alu_result;
wire       Cout;

alu ALU (
    .opcode(opcode),
    .A     (A),
    .B     (B),
    .result(alu_result),
    .Cout  (Cout)
);

assign alu_out   = alu_result;
assign carry_out = Cout;

// =====================================================
// MEMORY
// =====================================================
wire [7:0] mem_data;
reg        mem_write;
reg [7:0]  mem_data_in;
reg [7:0]  mem_addr;

data_memory DM (
    .clk         (clk),
    .write_enable(mem_write),
    .read_addr   (mem_addr),
    .write_addr  (mem_addr),
    .data_in     (mem_data_in),
    .data_out    (mem_data)
);

assign mem_data_out    = mem_data;
assign mem_addr_out    = mem_addr;
assign mem_write_out   = mem_write;
assign mem_data_in_out = mem_data_in;

// =====================================================
// WRITEBACK
// =====================================================
wire [7:0] wb_data;
wire [4:0] wb_reg;
wire [7:0] wb_mem_addr;

writeback_unit WB (
    .instruction  (instruction),
    .alu_result   (alu_result),
    .mem_data     (mem_data),
    .reg_src_data (reg_data1),
    .data_out     (wb_data),
    .reg_addr     (wb_reg),
    .mem_addr     (wb_mem_addr)
);

assign write_data  = wb_data;
assign write_reg   = wb_reg;
assign wb_data_out = wb_data;

// =====================================================
// CONTROL LOGIC
// =====================================================
always @(*) begin
    write_enable = 0;
    mem_write    = 0;
    mem_data_in  = 0;
    mem_addr     = 0;

    case(opcode)
        6'b000000: write_enable = 1;           // MOV immediate

        6'b000001: write_enable = 1;           // MOV register

        6'b000010: begin                        // LOAD
            mem_addr     = imm;
            write_enable = 1;
        end

        6'b000011: begin                        // STORE
            mem_addr    = mem_addr_store;
            mem_write   = 1;
            mem_data_in = reg_data1;
        end

        default: write_enable = 1;             // All ALU ops
    endcase
end

endmodule