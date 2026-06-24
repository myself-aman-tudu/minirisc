module data_memory #(
    parameter ADDR_WIDTH = 7,
    parameter DATA_WIDTH = 32
)(
    input  wire                   clk,
    input  wire                   mem_write,
    input  wire [ADDR_WIDTH-1:0]  address,
    input  wire [DATA_WIDTH-1:0]  write_data,
    output wire [DATA_WIDTH-1:0]  read_data
);
    reg [DATA_WIDTH-1:0] memory [0:(1<<ADDR_WIDTH)-1];

    always @(posedge clk) begin
        if (mem_write)
            memory[address] <= write_data;
    end

    assign read_data = memory[address];

endmodule
