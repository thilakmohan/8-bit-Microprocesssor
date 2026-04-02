module mux4_to_1(in0,in1,in2,in3,o1,s);
input [1:0] in0,in1,in2,in3;
input [1:0] s;
output reg [1:0] o1;
always @(*)
begin
    case (s)
        2'b00: o1 = in0;
        2'b01: o1 = in1;
        2'b10: o1 = in2;
        2'b11: o1 = in3;
        default: o1 = 2'b00;
    endcase
end
endmodule