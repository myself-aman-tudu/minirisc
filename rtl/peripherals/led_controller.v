module led_controller(
    input wire clk,
    input wire rst,
    input wire write_enable,
    input wire [31:0] write_data,
    input wire display_select,
    output wire [15:0] led
);

reg [31:0] led_reg;

always @(posedge clk or posedge rst) begin
    if (rst)
        led_reg <= 32'd0;
    else if (write_enable)
        led_reg <= write_data;
end

assign led = display_select
           ? led_reg[31:16]
           : led_reg[15:0];

endmodule