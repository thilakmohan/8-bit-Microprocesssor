module decode_unit(

input [31:0] instruction,
input [7:0] reg_data1,
input [7:0] reg_data2,

output reg [7:0] A,
output reg [7:0] B

);

wire [5:0] opcode;

assign opcode = instruction[31:26];
always @(*) 
begin

    case(opcode)
        6'b000100: begin A = reg_data1; B = reg_data2; end
        6'b000101: begin A = reg_data1; B = reg_data2; end
        6'b000110: begin A = reg_data1; B = 8'b00000000; end
        6'b000111: begin A = reg_data1; B = reg_data2; end
        6'b001000: begin A = reg_data1; B = reg_data2; end
        6'b001001: begin A = reg_data1; B = reg_data2; end
        6'b001010: begin A = reg_data1; B = reg_data2; end
        6'b001011: begin A = reg_data1; B = reg_data2; end
        6'b001100: begin A = reg_data1; B = reg_data2; end
        6'b001101: begin A = reg_data1; B = reg_data2; end
        6'b001110: begin A = reg_data1; B = 8'b00000000; end
        6'b001111: begin A = reg_data1; B = reg_data2; end
        6'b010000: begin A = reg_data1; B = reg_data2; end

    default: 
    begin
        A = 8'b00000000;
        B = 8'b00000000;
    end

    endcase

end

endmodule