// SUB R1, R2, R3 signifies R1 <- R2 - R3
module SUB(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    wire Cin = 1;
    wire Cout;
    rca32 subtractor (
        .a(R2),
        .b(~R3), // Two's complement: invert R3
        .cin(Cin),
        .sum(R1),
        .cout(Cout)
    );
endmodule