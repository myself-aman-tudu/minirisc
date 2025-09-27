// INC R1, R2 signifies R1 = R2 + 1
module INC(
    input [31:0] R2,
    output [31:0] R1
);
    wire cout;
    rca32 INC1 (
        .a(R2),
        .b(32'b00000000000000000000000000000001),
        .cin(1'b0),
        .sum(R1),
        .cout(cout)
    );  
endmodule

