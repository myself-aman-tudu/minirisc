`timescale 1ns/1ps

module tb_alu;

reg [3:0] alu_op;
reg [31:0] operand_a;
reg [31:0] operand_b;

wire [31:0] result;

alu dut(
    .alu_op(alu_op),
    .operand_a(operand_a),
    .operand_b(operand_b),
    .result(result)
);

initial begin
    alu_op = 0;
    operand_a = 0;
    operand_b = 0;

    #10;

    alu_op = 4'd0;
    operand_a = 32'd15;
    operand_b = 32'd7;

    #10;

    alu_op = 4'd1;
    operand_a = 32'd15;
    operand_b = 32'd7;

    #10;

    alu_op = 4'd2;
    operand_a = 32'h55AA55AA;
    operand_b = 32'h0F0F0F0F;

    #10;

    alu_op = 4'd3;
    operand_a = 32'h55AA55AA;
    operand_b = 32'h0F0F0F0F;

    #10;

    $finish;
end

endmodule