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