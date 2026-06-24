module branch_unit (
    input  wire [2:0]  br_op,
    input  wire [31:0] instruction,
    input  wire [31:0] rs_data,
    output reg  [31:0] next_pc
);
    wire flag;

    branch_comparator bc_inst (
        .branch_type(br_op[1:0]),
        .rs_data(rs_data),
        .flag(flag)
    );

    always @(*) begin
        if (flag) begin
            if (br_op == 3'b111)
                next_pc = {6'b0, instruction[25:0]};
            else
                next_pc = {11'b0, instruction[20:0]};
        end else begin
            next_pc = 32'h0;
        end
    end

endmodule
