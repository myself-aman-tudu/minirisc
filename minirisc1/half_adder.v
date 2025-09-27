module half_adder(
    input wire a, b,
    output wire sum, cout
);
    wire na, nb;
    assign na = ~a;
    assign nb = ~b;
    assign sum = a & (~b) | b & (~a);
    assign cout = a & b;
endmodule