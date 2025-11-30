`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.11.2025 20:56:09
// Design Name: 
// Module Name: ALU
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 


// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module program_counter(
input clk,
input reset,
output reg [7:0] pc_out);

always @(posedge clk or posedge reset) begin
if(reset)
pc_out <=8'd0;
    else if (pc_out >= 8'd7)
        pc_out <= 8'd0; 
else 
pc_out <=pc_out+1;
end
endmodule

module instruction_memory(
input [7:0] pc_out,
output reg [3:0] OP_CODE);
always @(*) begin
case(pc_out)
8'd0: OP_CODE=4'b0000;
8'd1: OP_CODE=4'b0001;
8'd2: OP_CODE=4'b0010;
8'd3: OP_CODE=4'b0011;
8'd4: OP_CODE=4'b0100;
8'd5: OP_CODE=4'b0101;
8'd6: OP_CODE=4'b0110;
8'd7: OP_CODE=4'b0111;
default: OP_CODE=4'b0000;
endcase
end
endmodule

module input_memory(
    input clk,
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] A_reg,
    output reg [7:0] B_reg
);

always @(posedge clk) begin
    A_reg <= A;
    B_reg <= B;
end
endmodule

module ALU(
    input [7:0] A,
    input [7:0] B,
    input [3:0] OP,
    output reg [15:0] ALU_OUT
    );
    localparam ADD = 4'b0000;
    localparam SUBTRACT = 4'b0001;
    localparam MULTIPLY= 4'b0010;
    localparam DEVIDE= 4'b0011;
    localparam MODULO= 4'b0100;
    localparam LEFT_SHIFT= 4'b0101;
    localparam RIGHT_SHIFT= 4'b0110;
    localparam COMPARE= 4'b0111;

    always @(*)begin
    case (OP)
    ADD: ALU_OUT=A+B;
    SUBTRACT: ALU_OUT=A-B;
    MULTIPLY: ALU_OUT= A*B;
    DEVIDE : ALU_OUT= (B==0)? 16'b0 : A/B;
    MODULO: ALU_OUT= (B==0)? 16'b0: A%B;
    LEFT_SHIFT: ALU_OUT=A<<1;
    RIGHT_SHIFT: ALU_OUT=A>>1;
    COMPARE: ALU_OUT=(A>B)? A:B;
default: ALU_OUT = 16'b0;

    endcase
    end
endmodule


module output_memory(
    input clk,
    input [15:0] ALU_OUT,
    output reg [15:0] ALU_OUT_REG
);

initial begin
      assign  ALU_OUT_REG = ALU_OUT;
end

endmodule



module cpu_top(
    input clk,
    input reset,
    input [7:0] A,
    input [7:0] B,
    output [15:0] ALU_OUT_REG
);

wire [7:0] pc_out;
wire [3:0] OP_CODE;
wire [7:0] A_reg;
wire [7:0] B_reg;
wire [15:0] ALU_OUT;

program_counter PC(
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out)
);

instruction_memory IM(
    .pc_out(pc_out),
    .OP_CODE(OP_CODE)
);

input_memory IPM(
    .clk(clk),
    .A(A),
    .B(B),
    .A_reg(A_reg),
    .B_reg(B_reg)
);

ALU al(
    .A(A_reg),
    .B(B_reg),
    .OP(OP_CODE),
    .ALU_OUT(ALU_OUT)
);

output_memory OPM(
    .ALU_OUT(ALU_OUT),
    .ALU_OUT_REG(ALU_OUT_REG)
);

endmodule


