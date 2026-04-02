module register_file(
    input clk,
    input write_enable,

    input [4:0] read_addr1,
    input [4:0] read_addr2,

    input [4:0] write_addr,
    input [7:0] data_in,

    output [7:0] data_out1,
    output [7:0] data_out2
);

reg [7:0] regfile [0:31];

// -------- READ (2 PORTS) --------
assign data_out1 = regfile[read_addr1];
assign data_out2 = regfile[read_addr2];

// -------- WRITE --------
always @(posedge clk)
begin
    if(write_enable)
        regfile[write_addr] <= data_in;
end

endmodule