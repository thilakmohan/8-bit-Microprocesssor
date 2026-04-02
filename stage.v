module stage(
    input  [7:0] A,
    input  [7:0] Q,
    input  [7:0] M,
    output [7:0] A2,
    output [7:0] Q2
);

wire [7:0] A1;
wire [7:0] Q1;
wire [7:0] MR;
wire[7:0] M1;

assign MR[7:0] = ~M[7:0] + 8'b1;

assign {A1, Q1} = {A[6:0],Q[7:0],1'b0};
assign M1[7:0] = A[7] ? M[7:0] : MR[7:0]; 

assign A2 = A1[7:0] + M1[7:0];

assign Q2 = (A2[7]) ?  {Q1[7:1], 1'b0} : {Q1[7:1], 1'b1};

endmodule
