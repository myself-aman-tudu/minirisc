// DEC R1, R2 signifies R1 = R2 - 1
module DEC(
    input [31:0] R2,
    output [31:0] R1
);
    wire cout;
    rca32 DEC1 (
        .a(R2),
        .b(32'hffffffff),
        .cin(1'b0),
        .sum(R1),
        .cout(cout)
    );  
endmodule