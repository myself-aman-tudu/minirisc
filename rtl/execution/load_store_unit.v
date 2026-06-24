module load_store_unit #(
    parameter DATA_WIDTH   = 32,
    parameter OFFSET_WIDTH = 16
)(
    input  wire                    mem_read,
    input  wire                    mem_write,
    input  wire [DATA_WIDTH-1:0]   base_data,
    input  wire [OFFSET_WIDTH-1:0] offset,
    input  wire [DATA_WIDTH-1:0]   store_data,
    input  wire [DATA_WIDTH-1:0]   memory_data,
    output wire [DATA_WIDTH-1:0]   address,
    output wire [DATA_WIDTH-1:0]   load_data
);
    wire [DATA_WIDTH-1:0] offset_ext;

    sign_extend #(
        .IN_WIDTH(OFFSET_WIDTH),
        .OUT_WIDTH(DATA_WIDTH)
    ) se_inst (
        .in(offset),
        .out(offset_ext)
    );

    assign address   = base_data + offset_ext;
    assign load_data = memory_data;

endmodule
