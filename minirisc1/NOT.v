// NOT R1, R2 signifies R1 <- ~R2
module NOT(
    input [31:0] R2,
    output [31:0] R1
);
    assign R1 = ~R2;
endmodule