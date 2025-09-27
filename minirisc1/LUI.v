// LUI R1, R2 signifies R1 <- {R2, 16'b0}
module LUI(
    input [31:0] R2,
    output [31:0] R1
);
    assign R1 = {R2[15:0], 16'b0};
endmodule
