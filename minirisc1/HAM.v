// HAM R1, R2 signifies R1 <- (count of 1s in R2)
module HAM(
    input [31:0] R2,
    output [31:0] R1
);
    integer i;
    always @(*) begin
        R1 = 32'b0;
        for (i = 0; i < 32; i = i + 1) begin
            R1 = R1 + R2[i];
        end
    end
endmodule
