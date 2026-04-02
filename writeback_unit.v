module writeback_unit(
    input  [31:0] instruction,
    input  [7:0]  alu_result,
    input  [7:0]  mem_data,
    input  [7:0]  reg_src_data,

    output reg [7:0] data_out,
    output reg [4:0] reg_addr,
    output reg [7:0] mem_addr
);

wire [5:0] opcode;
assign opcode = instruction[31:26];

always @(*) begin

    // default values
    data_out = 8'd0;
    reg_addr = 5'd0;
    mem_addr = 8'd0;

    case(opcode)

        // -------- IMMEDIATE MOVE --------
        6'b000000: begin
            data_out = instruction[7:0];
            reg_addr = instruction[25:21];
        end

        // -------- REGISTER MOVE --------
        6'b000001: begin
            data_out = reg_src_data;
            reg_addr = instruction[25:21];
        end

        // -------- LOAD --------
        6'b000010: begin
            data_out = mem_data;
            reg_addr = instruction[25:21];
        end

        // -------- STORE --------
        6'b000011: begin
            data_out = reg_src_data;   // used for memory write
            mem_addr = instruction[7:0];
        end

        // -------- ALL ALU OPERATIONS --------
        default: begin
            data_out = alu_result;
            reg_addr = instruction[20:16]; // ⭐ CORRECT DESTINATION
        end

    endcase

end

endmodule