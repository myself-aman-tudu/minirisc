`timescale 1ns/1ps

module tb_memory;

reg clk;
reg rst;
reg mem_read;
reg mem_write;

reg [6:0] address;
reg [31:0] write_data;

wire [31:0] read_data;

data_memory dut(
    .clk(clk),
    .rst(rst),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .address(address),
    .write_data(write_data),
    .read_data(read_data)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;

    mem_read = 0;
    mem_write = 0;

    #20;

    rst = 0;

    address = 7'd10;
    write_data = 32'd1234;
    mem_write = 1;

    #10;

    mem_write = 0;
    mem_read = 1;

    #10;

    mem_read = 0;

    #20;

    $finish;
end

endmodule