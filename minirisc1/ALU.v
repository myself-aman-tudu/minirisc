// AND R1, R2, R3 signifies R1 <- R2 & R3
module AND(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 & R3;
endmodule

module ADD(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    wire Cin = 0;
    wire Cout;
    rca32 adder (
        .a(R2),
        .b(R3),
        .cin(Cin),
        .sum(R1),
        .cout(Cout)
    );
endmodule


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

// HAM R1, R2 signifies R1 <- (count of 1s in R2)
module HAM(
    input [31:0] R2,
    output reg [31:0] R1
);
    integer i;
    always @(*) begin
        R1 = 32'b0;
        for (i = 0; i < 32; i = i + 1) begin
            R1 = R1 + R2[i];
        end
    end
endmodule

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

// LUI R1, R2 signifies R1 <- {R2, 16'b0}
module LUI(
    input [31:0] R2,
    output [31:0] R1
);
    assign R1 = {R2[15:0], 16'b0};
endmodule

// NOR R1, R2, R3 signifies R1 <- ~(R2 | R3)
module NOR(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = ~(R2 | R3);
endmodule

// NOT R1, R2 signifies R1 <- ~R2
module NOT(
    input [31:0] R2,
    output [31:0] R1
);
    assign R1 = ~R2;
endmodule// OR R1, R2, R3 signifies R1 <- R2 | R3
module OR(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 | R3;
endmodule

module rca16 (a, b, cin, sum, cout);
  input [15:0] a, b;
  input cin;
  output [15:0] sum;
  output cout;
  wire c1, c2, c3;

  rca4 r1 (.a(a[3:0]), .b(b[3:0]), .cin(cin), .sum(sum[3:0]), .cout(c1));
  rca4 r2 (.a(a[7:4]), .b(b[7:4]), .cin(c1), .sum(sum[7:4]), .cout(c2));
  rca4 r3 (.a(a[11:8]), .b(b[11:8]), .cin(c2), .sum(sum[11:8]), .cout(c3));
  rca4 r4 (.a(a[15:12]), .b(b[15:12]), .cin(c3), .sum(sum[15:12]), .cout(cout));

endmodule

module rca32 (
    input [31:0] a, b,
    input cin,
    output [31:0] sum,
    output cout
);
    wire c1, c2, c3;

    rca16 r1 (.a(a[15:0]), .b(b[15:0]), .cin(cin), .sum(sum[15:0]), .cout(c1));
    rca16 r2 (.a(a[31:16]), .b(b[31:16]), .cin(c1), .sum(sum[31:16]), .cout(cout));

endmodule

module rca4(
    input [3:0]  a, b,
    input cin,
    output [3:0] sum,
    output cout
);
    wire c0, c1, c2;

    full_adder f0(
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(c0)
    );

    full_adder f1(
        .a(a[1]),
        .b(b[1]),
        .cin(c0),
        .sum(sum[1]),
        .cout(c1)
    );

    full_adder f2(
        .a(a[2]),
        .b(b[2]),
        .cin(c1),
        .sum(sum[2]),
        .cout(c2)
    );

    full_adder f3(
        .a(a[3]),
        .b(b[3]),
        .cin(c2),
        .sum(sum[3]),
        .cout(cout)
    );
endmodule

// SGT R1, R2, R3 signifies R1 <- (R2 > R3) ? 1 : 0
module SGT(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = (R2 > R3) ? 32'b1 : 32'b0;
endmodule  

// SLA R1, R2 signifies R1 <- R1 << R2[0]
module SLA(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 << R3[4:0];
endmodule

// SLT R1, R2, R3 signifies R1 <- (R2 < R3) ? 1 : 0
module SLT(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = (R2 < R3) ? 32'b1 : 32'b0;
endmodule

// SRA R2, R3 signifies R1 <- R2 >>> R3[0]
module SRA(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 >>> R3[4:0];
endmodule

// SRL R2, R3 signifies R1 <- R2 >> R3[0]
module SRL(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 >> R3[4:0];
endmodule

// SUB R1, R2, R3 signifies R1 <- R2 - R3
module SUB(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    wire Cin = 1;
    wire Cout;
    rca32 subtractor (
        .a(R2),
        .b(~R3), // Two's complement: invert R3
        .cin(Cin),
        .sum(R1),
        .cout(Cout)
    );
endmodule

// XOR R1, R2, R3 signifies R1 <- R2 ^ R3
module XOR(
    input [31:0] R2,
    input [31:0] R3,
    output [31:0] R1
);
    assign R1 = R2 ^ R3;
endmodule