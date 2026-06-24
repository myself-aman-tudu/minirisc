module instruction_memory #(
    parameter ADDR_WIDTH = 8,
    parameter DATA_WIDTH = 32,
    parameter MEM_FILE = "instruction.mem"
)(
    input wire [ADDR_WIDTH-1:0] address,
    output wire [DATA_WIDTH-1:0] instruction
);

reg [DATA_WIDTH-1:0] memory [0:(1<<ADDR_WIDTH)-1];

initial begin
    $readmemh(MEM_FILE, memory);
end

assign instruction = memory[address];

endmodule