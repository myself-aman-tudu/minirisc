module pc_increment #(
    parameter PC_INCREMENT = 32'd1
)(
    input  wire [31:0] pc,
    output wire [31:0] next_pc
);
    assign next_pc = pc + PC_INCREMENT;

endmodule
