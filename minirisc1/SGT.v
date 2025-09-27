// SGT R1, R2, R3 signifies R1 <- (R2 > R3) ? 1 : 0
module SGT(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = (R2 > R3) ? 32'b1 : 32'b0;
endmodule  