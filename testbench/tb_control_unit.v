`timescale 1ns/1ps

module tb_control_unit;

reg clk;
reg reset;
reg [31:0] instruction;

wire [3:0] aluOp;
wire [2:0] brOp;
wire aluSrc;
wire regAluOut;
wire wrMem;
wire rdMem;
wire wrReg;
wire mToReg;
wire immSel;
wire updPC;
wire haltProcess;

control_unit dut(
    .instruction(instruction),
    .clk(clk),
    .reset(reset),
    .aluOp(aluOp),
    .brOp(brOp),
    .aluSrc(aluSrc),
    .regAluOut(regAluOut),
    .wrMem(wrMem),
    .rdMem(rdMem),
    .wrReg(wrReg),
    .mToReg(mToReg),
    .immSel(immSel),
    .updPC(updPC),
    .haltProcess(haltProcess)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;

    #20;

    reset = 0;

    instruction = 32'h00000000;

    #20;

    instruction = 32'h04000000;

    #20;

    instruction = 32'h08000000;

    #20;

    instruction = 32'h58000000;

    #20;

    $finish;
end

endmodule