module branch_comparator (
    input  wire [1:0]  branch_type,
    input  wire [31:0] rs_data,
    output reg         flag
);
    always @(*) begin
        case (branch_type)
            2'b11: flag = 1'b1;
            2'b00: flag = ($signed(rs_data) < 0) ? 1'b1 : 1'b0;
            2'b01: flag = ($signed(rs_data) > 0) ? 1'b1 : 1'b0;
            2'b10: flag = (rs_data == 32'h0)     ? 1'b1 : 1'b0;
            default: flag = 1'b0;
        endcase
    end

endmodule
