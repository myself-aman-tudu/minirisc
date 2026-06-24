module datapath (
    input  wire        clk,
    input  wire        rst,
    input  wire [31:0] instruction,
    input  wire [3:0]  alu_op,
    input  wire        alu_src,
    input  wire        reg_dst,
    input  wire        mem_read,
    input  wire        mem_write,
    input  wire        mem_to_reg,
    input  wire        reg_write,
    output wire [31:0] rs_data,
    output wire [31:0] rt_data,
    output wire [31:0] alu_result
);
    wire [5:0]  opcode;
    wire [4:0]  rs, rt, rd;
    wire [4:0]  shamt;
    wire [5:0]  funct;
    wire [15:0] imm16;
    wire [20:0] imm21;
    wire [25:0] imm26;

    wire [31:0] imm_ext;
    wire [31:0] alu_in_b;
    wire [4:0]  write_addr;
    wire [31:0] write_data;
    wire [31:0] mem_read_data;

    instruction_decoder decoder (
        .instruction(instruction),
        .opcode(opcode),
        .rs(rs),
        .rt(rt),
        .rd(rd),
        .shamt(shamt),
        .funct(funct),
        .imm16(imm16),
        .imm21(imm21),
        .imm26(imm26)
    );

    sign_extend #(.IN_WIDTH(16), .OUT_WIDTH(32)) se_inst (
        .in(imm16),
        .out(imm_ext)
    );

    register_file rf (
        .clk(clk),
        .rst(rst),
        .rs_addr(rs),
        .rt_addr(rt),
        .rd_addr(write_addr),
        .write_data(write_data),
        .reg_write(reg_write),
        .rs_data(rs_data),
        .rt_data(rt_data)
    );

    assign alu_in_b  = alu_src  ? imm_ext  : rt_data;
    assign write_addr = reg_dst ? rd        : rt;
    assign write_data = mem_to_reg ? mem_read_data : alu_result;

    alu_top alu_inst (
        .alu_op(alu_op),
        .a(rs_data),
        .b(alu_in_b),
        .result(alu_result)
    );

    data_memory dmem (
        .clk(clk),
        .mem_write(mem_write),
        .address(alu_result[6:0]),
        .write_data(rt_data),
        .read_data(mem_read_data)
    );

endmodule
