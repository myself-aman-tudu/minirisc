module control_unit (
    input  wire [31:0] instruction,
    output reg  [3:0]  alu_op,
    output reg  [2:0]  br_op,
    output reg         alu_src,
    output reg         reg_dst,
    output reg         mem_write,
    output reg         mem_read,
    output reg         mem_to_reg,
    output reg         reg_write,
    output reg         halt
);
    wire [5:0] opcode;
    wire [5:0] funct;

    assign opcode = instruction[31:26];
    assign funct  = instruction[5:0];

    localparam R_TYPE = 6'h00,
               ADDI   = 6'h01,
               SUBI   = 6'h02,
               LD     = 6'h0D,
               ST     = 6'h0E,
               JMP    = 6'h0F,
               BEQ    = 6'h10,
               BNE    = 6'h11,
               BPL    = 6'h12,
               BMI    = 6'h13,
               HALT   = 6'h16;

    always @(*) begin
        alu_op    = 4'h0;
        br_op     = 3'b100;
        alu_src   = 1'b0;
        reg_dst   = 1'b0;
        mem_write = 1'b0;
        mem_read  = 1'b0;
        mem_to_reg = 1'b0;
        reg_write = 1'b0;
        halt      = 1'b0;

        case (opcode)
            R_TYPE: begin
                alu_op    = funct[3:0];
                reg_dst   = 1'b1;
                reg_write = 1'b1;
            end
            ADDI: begin
                alu_op    = 4'h0;
                alu_src   = 1'b1;
                reg_write = 1'b1;
            end
            SUBI: begin
                alu_op    = 4'h1;
                alu_src   = 1'b1;
                reg_write = 1'b1;
            end
            LD: begin
                alu_op     = 4'h0;
                alu_src    = 1'b1;
                mem_read   = 1'b1;
                mem_to_reg = 1'b1;
                reg_write  = 1'b1;
            end
            ST: begin
                alu_op    = 4'h0;
                alu_src   = 1'b1;
                mem_write = 1'b1;
            end
            JMP: begin
                br_op = 3'b111;
            end
            BEQ: begin
                br_op  = 3'b010;
                alu_op = 4'h1;
            end
            BNE: begin
                br_op  = 3'b011;
                alu_op = 4'h1;
            end
            BPL: begin
                br_op = 3'b001;
            end
            BMI: begin
                br_op = 3'b000;
            end
            HALT: begin
                halt = 1'b1;
            end
        endcase
    end

endmodule
