module register_file (
    input  wire        clk,
    input  wire        rst,
    input  wire [4:0]  rs_addr,
    input  wire [4:0]  rt_addr,
    input  wire [4:0]  rd_addr,
    input  wire [31:0] write_data,
    input  wire        reg_write,
    output wire [31:0] rs_data,
    output wire [31:0] rt_data
);
    reg [31:0] reg_bank [31:0];

    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                reg_bank[i] <= 32'd0;
        end else if (reg_write && rd_addr != 5'd0) begin
            reg_bank[rd_addr] <= write_data;
        end
    end

    assign rs_data = (rs_addr == 5'd0) ? 32'd0 : reg_bank[rs_addr];
    assign rt_data = (rt_addr == 5'd0) ? 32'd0 : reg_bank[rt_addr];

endmodule
