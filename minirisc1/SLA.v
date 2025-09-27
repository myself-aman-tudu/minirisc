// SLA R1, R2 signifies R1 <- R1 << R2[0]
module SLA(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 << R3[0];
endmodule