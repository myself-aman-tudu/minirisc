`timescale 1ns/1ps

module tb_register_file;

reg clk;
reg rst;
reg reg_write;

reg [4:0] rs_addr;
reg [4:0] rt_addr;
reg [4:0] rd_addr;
reg [31:0] write_data;

wire [31:0] rs_data;
wire [31:0] rt_data;

register_file dut(
    .clk(clk),
    .rst(rst),
    .rs_addr(rs_addr),
    .rt_addr(rt_addr),
    .rd_addr(rd_addr),
    .write_data(write_data),
    .reg_write(reg_write),
    .rs_data(rs_data),
    .rt_data(rt_data)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    reg_write = 0;

    #20;

    rst = 0;

    rd_addr = 5'd1;
    write_data = 32'd25;
    reg_write = 1;

    #10;

    reg_write = 0;

    rs_addr = 5'd1;
    rt_addr = 5'd0;

    #20;

    $finish;
end

endmodule