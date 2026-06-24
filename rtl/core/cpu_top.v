module cpu_top (
    input wire clk,
    input wire rst
);
    wire [31:0] pc;
    wire [31:0] next_pc_inc;
    wire [31:0] next_pc_branch;
    wire [31:0] next_pc;
    wire [31:0] instruction;

    wire [3:0]  alu_op;
    wire [2:0]  br_op;
    wire        alu_src;
    wire        reg_dst;
    wire        mem_write;
    wire        mem_read;
    wire        mem_to_reg;
    wire        reg_write;
    wire        halt;

    wire [31:0] rs_data;
    wire [31:0] alu_result;
    wire        branch_flag;

    program_counter pc_reg (
        .clk(clk),
        .rst(rst),
        .pc_write(~halt),
        .next_pc(next_pc),
        .pc(pc)
    );

    pc_increment pc_inc (
        .pc(pc),
        .next_pc(next_pc_inc)
    );

    instruction_memory imem (
        .address(pc[7:0]),
        .instruction(instruction)
    );

    control_unit ctrl (
        .instruction(instruction),
        .alu_op(alu_op),
        .br_op(br_op),
        .alu_src(alu_src),
        .reg_dst(reg_dst),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .mem_to_reg(mem_to_reg),
        .reg_write(reg_write),
        .halt(halt)
    );

    datapath dp (
        .clk(clk),
        .rst(rst),
        .instruction(instruction),
        .alu_op(alu_op),
        .alu_src(alu_src),
        .reg_dst(reg_dst),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .reg_write(reg_write),
        .rs_data(rs_data),
        .rt_data(),
        .alu_result(alu_result)
    );

    branch_comparator bc (
        .branch_type(br_op[1:0]),
        .rs_data(rs_data),
        .flag(branch_flag)
    );

    branch_unit bu (
        .br_op(br_op),
        .instruction(instruction),
        .rs_data(rs_data),
        .next_pc(next_pc_branch)
    );

    assign next_pc = branch_flag ? next_pc_branch : next_pc_inc;

endmodule
