// Execution units: adder hierarchy, logic, shift, compare, popcount

module half_adder (
    input  wire a, b,
    output wire sum, cout
);
    assign sum  = a ^ b;
    assign cout = a & b;
endmodule

module full_adder (
    input  wire a, b, cin,
    output wire sum, cout
);
    wire s1, c1, c2;
    half_adder h1 (.a(a),  .b(b),   .sum(s1),  .cout(c1));
    half_adder h2 (.a(s1), .b(cin), .sum(sum),  .cout(c2));
    assign cout = c1 | c2;
endmodule

module rca4 (
    input  wire [3:0] a, b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire c0, c1, c2;
    full_adder f0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c0));
    full_adder f1 (.a(a[1]), .b(b[1]), .cin(c0),  .sum(sum[1]), .cout(c1));
    full_adder f2 (.a(a[2]), .b(b[2]), .cin(c1),  .sum(sum[2]), .cout(c2));
    full_adder f3 (.a(a[3]), .b(b[3]), .cin(c2),  .sum(sum[3]), .cout(cout));
endmodule

module rca16 (
    input  wire [15:0] a, b,
    input  wire        cin,
    output wire [15:0] sum,
    output wire        cout
);
    wire c1, c2, c3;
    rca4 r0 (.a(a[3:0]),   .b(b[3:0]),   .cin(cin), .sum(sum[3:0]),   .cout(c1));
    rca4 r1 (.a(a[7:4]),   .b(b[7:4]),   .cin(c1),  .sum(sum[7:4]),   .cout(c2));
    rca4 r2 (.a(a[11:8]),  .b(b[11:8]),  .cin(c2),  .sum(sum[11:8]),  .cout(c3));
    rca4 r3 (.a(a[15:12]), .b(b[15:12]), .cin(c3),  .sum(sum[15:12]), .cout(cout));
endmodule

module rca32 (
    input  wire [31:0] a, b,
    input  wire        cin,
    output wire [31:0] sum,
    output wire        cout
);
    wire c1;
    rca16 r0 (.a(a[15:0]),  .b(b[15:0]),  .cin(cin), .sum(sum[15:0]),  .cout(c1));
    rca16 r1 (.a(a[31:16]), .b(b[31:16]), .cin(c1),  .sum(sum[31:16]), .cout(cout));
endmodule

module add32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    wire cout;
    rca32 adder (.a(r2), .b(r3), .cin(1'b0), .sum(r1), .cout(cout));
endmodule

module sub32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    wire cout;
    rca32 subtractor (.a(r2), .b(~r3), .cin(1'b1), .sum(r1), .cout(cout));
endmodule

module inc32 (
    input  wire [31:0] r2,
    output wire [31:0] r1
);
    wire cout;
    rca32 inc_adder (.a(r2), .b(32'h00000001), .cin(1'b0), .sum(r1), .cout(cout));
endmodule

module dec32 (
    input  wire [31:0] r2,
    output wire [31:0] r1
);
    wire cout;
    rca32 dec_adder (.a(r2), .b(32'hffffffff), .cin(1'b0), .sum(r1), .cout(cout));
endmodule

module and32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = r2 & r3;
endmodule

module or32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = r2 | r3;
endmodule

module xor32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = r2 ^ r3;
endmodule

module nor32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = ~(r2 | r3);
endmodule

module not32 (
    input  wire [31:0] r2,
    output wire [31:0] r1
);
    assign r1 = ~r2;
endmodule

module sla32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = r2 << r3[4:0];
endmodule

module srl32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = r2 >> r3[4:0];
endmodule

module sra32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = $signed(r2) >>> r3[4:0];
endmodule

module slt32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = ($signed(r2) < $signed(r3)) ? 32'h00000001 : 32'h0;
endmodule

module sgt32 (
    input  wire [31:0] r2, r3,
    output wire [31:0] r1
);
    assign r1 = ($signed(r2) > $signed(r3)) ? 32'h00000001 : 32'h0;
endmodule

module lui32 (
    input  wire [31:0] r2,
    output wire [31:0] r1
);
    assign r1 = {r2[15:0], 16'h0};
endmodule

module popcount32 (
    input  wire [31:0] r2,
    output reg  [31:0] r1
);
    integer i;
    always @(*) begin
        r1 = 32'h0;
        for (i = 0; i < 32; i = i + 1)
            r1 = r1 + {{31{1'b0}}, r2[i]};
    end
endmodule
