// SRA R2, R3 signifies R1 <- R2 >>> R3[0]
module SRA(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 >>> R3[0];
endmodule