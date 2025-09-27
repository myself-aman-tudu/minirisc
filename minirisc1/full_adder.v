module full_adder(
    input a, b, cin,
    output sum, cout
);
    wire s1, c1, c2;
    half_adder h1 (
        .a(a),
        .b(b),
        .sum(s1),
        .cout(c1)
    );
    half_adder h2 (
        .a(s1),
        .b(cin),
        .sum(sum),
        .cout(c2)
    );
    assign cout = c1 | c2;
endmodule