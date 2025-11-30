`timescale 1ns / 1ps

module cpu_top_tb();

    reg clk, reset;
    reg [7:0] A, B;
    wire [15:0] ALU_OUT_REG;

    cpu_top UUT(
        .clk(clk),
        .reset(reset),
        .A(A),
        .B(B),
        .ALU_OUT_REG(ALU_OUT_REG)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        A = 8'd11;
        B = 8'd10;

        #10 reset = 0;  

        repeat(10) begin
            @(posedge clk);
            #1;

            $display("time=%0t | PC=%0d | OP_CODE=%b | A_reg=%0d | B_reg=%0d | ALU_OUT=%0d",
                     $time,
                     UUT.pc_out,
                     UUT.OP_CODE,
                     UUT.A_reg,
                     UUT.B_reg,
                     ALU_OUT_REG);
        end

        $finish;
    end

endmodule
