// AND R1, R2, R3 signifies R1 <- R2 & R3
module AND(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 & R3;
endmodule







