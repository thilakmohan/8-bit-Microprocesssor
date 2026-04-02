`include "processor.v"

module processor_tb;

// =====================================================
// INPUTS
// =====================================================
reg        clk;
reg        reset;
reg        load;
reg [31:0] instr_in;
reg [5:0]  addr_instruction;

// =====================================================
// OUTPUTS (all wired from updated processor)
// =====================================================
// Fetch
wire [31:0] instruction_out;
wire [5:0]  pc_out;

// Decode
wire [5:0]  opcode_out;
wire [4:0]  Rdst_out;
wire [7:0]  imm_out;
wire [4:0]  Rsrc1_out;
wire [4:0]  Rsrc2_out;
wire [7:0]  mem_addr_store_out;
wire [7:0]  A_out;
wire [7:0]  B_out;

// Register File
wire [7:0]  reg_data1_out;
wire [7:0]  reg_data2_out;
wire [4:0]  write_reg_out;
wire [7:0]  write_data_out;
wire        write_enable_out;

// ALU
wire [7:0]  alu_out;
wire        carry_out;

// Memory
wire [7:0]  mem_data_out;
wire [7:0]  mem_addr_out;
wire        mem_write_out;
wire [7:0]  mem_data_in_out;

// Writeback
wire [7:0]  wb_data_out;

// =====================================================
// DUT INSTANTIATION
// =====================================================
processor DUT (
    .clk                (clk),
    .reset              (reset),
    .load               (load),
    .instr_in           (instr_in),
    .addr_instruction   (addr_instruction),

    .instruction_out    (instruction_out),
    .pc_out             (pc_out),

    .opcode_out         (opcode_out),
    .Rdst_out           (Rdst_out),
    .imm_out            (imm_out),
    .Rsrc1_out          (Rsrc1_out),
    .Rsrc2_out          (Rsrc2_out),
    .mem_addr_store_out (mem_addr_store_out),
    .A_out              (A_out),
    .B_out              (B_out),

    .reg_data1_out      (reg_data1_out),
    .reg_data2_out      (reg_data2_out),
    .write_reg_out      (write_reg_out),
    .write_data_out     (write_data_out),
    .write_enable_out   (write_enable_out),

    .alu_out            (alu_out),
    .carry_out          (carry_out),

    .mem_data_out       (mem_data_out),
    .mem_addr_out       (mem_addr_out),
    .mem_write_out      (mem_write_out),
    .mem_data_in_out    (mem_data_in_out),

    .wb_data_out        (wb_data_out)
);

// =====================================================
// CLOCK
// =====================================================
always #5 clk = ~clk;

// =====================================================
// WAVEFORM DUMP
// =====================================================
initial begin
    $dumpfile("processor_tb.vcd");
    $dumpvars(0, processor_tb);
end

// =====================================================
// MONITOR — prints every clock cycle during execution
// =====================================================
initial begin
    $monitor("T=%0t | PC=%0d | OPCODE=%b | A=%0d B=%0d | ALU=%0d CY=%b | WrReg=R%0d WrDat=%0d WrEn=%b | MemAdr=%0d MemWr=%b",
        $time,
        pc_out,
        opcode_out,
        A_out, B_out,
        alu_out, carry_out,
        write_reg_out, write_data_out, write_enable_out,
        mem_addr_out, mem_write_out
    );
end

// =====================================================
// TASK: display register file snapshot
// =====================================================
task show_registers;
    integer i;
    begin
        $display("\n===== REGISTER FILE SNAPSHOT (T=%0t) =====", $time);
        for (i = 0; i < 32; i = i + 1)
            $display("  R%-2d = %0d (0x%02h)", i, DUT.RF.regfile[i], DUT.RF.regfile[i]);
        $display("===========================================\n");
    end
endtask

// =====================================================
// TASK: display data memory snapshot (0-15)
// =====================================================
task show_memory;
    integer i;
    begin
        $display("\n===== DATA MEMORY SNAPSHOT [0-15] (T=%0t) =====", $time);
        for (i = 0; i < 16; i = i + 1)
            $display("  MEM[%0d] = %0d (0x%02h)", i, DUT.DM.mem[i], DUT.DM.mem[i]);
        $display("================================================\n");
    end
endtask

// =====================================================
// MAIN TEST SEQUENCE
// =====================================================
initial begin
    clk   = 0;
    reset = 1;
    load  = 1;
    instr_in = 0;
    addr_instruction = 0;

    #10;
    reset = 0;

    $display("\n========== PHASE 1: LOADING INSTRUCTIONS ==========");

    // --------------------------------------------------
    // MOV Immediate: Load values into R1-R8
    // opcode=000000, format: {opcode[6], Rdst[5], pad[13], imm[8]}
    // --------------------------------------------------
    addr_instruction=0;  instr_in={6'b000000,5'd1, 13'd0, 8'd10}; #10; // R1 = 10
    addr_instruction=1;  instr_in={6'b000000,5'd2, 13'd0, 8'd20}; #10; // R2 = 20
    addr_instruction=2;  instr_in={6'b000000,5'd3, 13'd0, 8'd30}; #10; // R3 = 30
    addr_instruction=3;  instr_in={6'b000000,5'd4, 13'd0, 8'd40}; #10; // R4 = 40
    addr_instruction=4;  instr_in={6'b000000,5'd5, 13'd0, 8'd5};  #10; // R5 = 5
    addr_instruction=5;  instr_in={6'b000000,5'd6, 13'd0, 8'd6};  #10; // R6 = 6
    addr_instruction=6;  instr_in={6'b000000,5'd7, 13'd0, 8'd7};  #10; // R7 = 7
    addr_instruction=7;  instr_in={6'b000000,5'd8, 13'd0, 8'd8};  #10; // R8 = 8

    // --------------------------------------------------
    // ADD: R9 = R1 + R2 (10+20=30)
    // opcode=000100, format: {opcode[6], Rdst1[5], Rdst2[5], pad[6], Rsrc2[5], Rsrc1[5]}
    // --------------------------------------------------
    addr_instruction=8;  instr_in={6'b000100, 5'd9,  5'd0, 6'd0, 5'd2, 5'd1}; #10;

    // --------------------------------------------------
    // SUB: R10 = R4 - R3 (40-30=10)
    // --------------------------------------------------
    addr_instruction=9;  instr_in={6'b000101, 5'd10, 5'd0, 6'd0, 5'd3, 5'd4}; #10;

    // --------------------------------------------------
    // AND: R11 = R5 & R6 (5&6=4)
    // opcode=000000 is MOV, logical AND not listed — using OR (001001) as example
    // OR: R11 = R5 | R6 (5|6=7)
    // --------------------------------------------------
    addr_instruction=10; instr_in={6'b001001, 5'd11, 5'd0, 6'd0, 5'd5, 5'd6}; #10;

    // --------------------------------------------------
    // XOR: R12 = R7 ^ R8 (7^8=15)
    // --------------------------------------------------
    addr_instruction=11; instr_in={6'b001010, 5'd12, 5'd0, 6'd0, 5'd7, 5'd8}; #10;

    // --------------------------------------------------
    // NOT: R13 = ~R1
    // opcode=001110, format: {opcode[6], Rdst1[5], Rdst2[5], pad[6], Rsrc2[5], Rsrc1[5]}
    // --------------------------------------------------
    addr_instruction=12; instr_in={6'b001110, 5'd13, 5'd0, 6'd0, 5'd0, 5'd1}; #10;

    // --------------------------------------------------
    // STORE: MEM[50] = R2 (value 20)
    // opcode=000011, format: {opcode[6], DstAddr[8], pad[13], Rsrc[5]}
    // --------------------------------------------------
    addr_instruction=13; instr_in={6'b000011, 8'd50, 13'd0, 5'd2}; #10;

    // --------------------------------------------------
    // LOAD: R14 = MEM[50] (should be 20)
    // opcode=000010, format: {opcode[6], Rdst[5], pad[13], SrcAddr[8]}
    // --------------------------------------------------
    addr_instruction=14; instr_in={6'b000010, 5'd14, 13'd0, 8'd50}; #10;

    // --------------------------------------------------
    // Register MOV: R15 = R9
    // opcode=000001, format: {opcode[6], Rdst[5], pad[16], Rsrc[5]}
    // --------------------------------------------------
    addr_instruction=15; instr_in={6'b000001, 5'd15, 16'd0, 5'd9}; #10;

    // --------------------------------------------------
    // MUL: {R17,R16} = R1 * R5  (10*5=50)
    // opcode=000111, format: {opcode[6], Rdst2[5], Rdst1[5], pad[6], Rsrc2[5], Rsrc1[5]}
    // --------------------------------------------------
    addr_instruction=16; instr_in={6'b000111, 5'd17, 5'd16, 6'd0, 5'd5, 5'd1}; #10;

    // --------------------------------------------------
    // Left Shift: R18 = R2 << R5  (20 << 5 ... LSBs)
    // opcode=001111
    // --------------------------------------------------
    addr_instruction=17; instr_in={6'b001111, 5'd18, 5'd0, 6'd0, 5'd5, 5'd2}; #10;

    // --------------------------------------------------
    // Right Shift: R19 = R4 >> R5  (40 >> 5)
    // opcode=010000
    // --------------------------------------------------
    addr_instruction=18; instr_in={6'b010000, 5'd19, 5'd0, 6'd0, 5'd5, 5'd4}; #10;

    // --------------------------------------------------
    // EXECUTION PHASE
    // --------------------------------------------------
    load = 0;
    $display("\n========== PHASE 2: EXECUTING ==========");

    #400;

    // --------------------------------------------------
    // RESULTS
    // --------------------------------------------------
    $display("\n========== PHASE 3: RESULTS ==========");

    $display("--- MOV Immediate ---");
    $display("  R1  = %0d (expect 10)", DUT.RF.regfile[1]);
    $display("  R2  = %0d (expect 20)", DUT.RF.regfile[2]);
    $display("  R3  = %0d (expect 30)", DUT.RF.regfile[3]);
    $display("  R4  = %0d (expect 40)", DUT.RF.regfile[4]);

    $display("--- ADD/SUB ---");
    $display("  R9  = R1+R2 = %0d (expect 30)", DUT.RF.regfile[9]);
    $display("  R10 = R4-R3 = %0d (expect 10)", DUT.RF.regfile[10]);

    $display("--- Logic ---");
    $display("  R11 = R5|R6  = %0d (expect 7)",  DUT.RF.regfile[11]);
    $display("  R12 = R7^R8  = %0d (expect 15)", DUT.RF.regfile[12]);
    $display("  R13 = ~R1    = %0d (expect 245)",DUT.RF.regfile[13]);

    $display("--- Load/Store ---");
    $display("  MEM[50]     = %0d (expect 20)", DUT.DM.mem[50]);
    $display("  R14=MEM[50] = %0d (expect 20)", DUT.RF.regfile[14]);

    $display("--- Register MOV ---");
    $display("  R15 = R9 = %0d (expect 30)", DUT.RF.regfile[15]);

    $display("--- Multiply ---");
    $display("  R16,R17 = R1*R5 = %0d (expect 50)", DUT.RF.regfile[16]);

    $display("--- Shift ---");
    $display("  R18 = R2<<R5 = %0d", DUT.RF.regfile[18]);
    $display("  R19 = R4>>R5 = %0d", DUT.RF.regfile[19]);

    // Full snapshots
    show_registers;
    show_memory;

    $display("\n========== SIMULATION COMPLETE ==========\n");
    $finish;
end

endmodule