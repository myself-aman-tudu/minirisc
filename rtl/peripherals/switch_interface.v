module switch_interface(
    input wire [15:0] sw,
    output wire [31:0] switch_data
);

assign switch_data = {16'd0, sw};

endmodule