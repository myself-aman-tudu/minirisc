`timescale 1ns/1ps

module tb_ALU;

    reg  [31:0] a, b;
    wire [31:0] out_add, out_sub, out_and, out_or, out_xor, out_nor;
    wire [31:0] out_not, out_sl, out_srl, out_sra, out_inc, out_dec;
    wire [31:0] out_slt, out_sgt, out_lui, out_ham;

    // Instantiate all modules
    ADD u_add (.R2(a), .R3(b), .R1(out_add));
    SUB u_sub (.R2(a), .R3(b), .R1(out_sub));
    AND u_and (.R2(a), .R3(b), .R1(out_and));
    OR  u_or  (.R2(a), .R3(b), .R1(out_or));
    XOR u_xor (.R2(a), .R3(b), .R1(out_xor));
    NOR u_nor (.R2(a), .R3(b), .R1(out_nor));
    NOT u_not (.R2(a), .R1(out_not));
    SLA u_sl  (.R2(a), .R3(b), .R1(out_sl));
    SRL u_srl (.R2(a), .R3(b), .R1(out_srl));
    SRA u_sra (.R2(a), .R3(b), .R1(out_sra));
    INC u_inc (.R2(a), .R1(out_inc));
    DEC u_dec (.R2(a), .R1(out_dec));
    SLT u_slt (.R2(a), .R3(b), .R1(out_slt));
    SGT u_sgt (.R2(a), .R3(b), .R1(out_sgt));
    LUI u_lui (.R2(a), .R1(out_lui));
    HAM u_ham (.R2(a), .R1(out_ham));

    initial begin
        // initialize inputs
        a = 32'h12345678;
        b = 32'h87654321;

        // Show all results in sequence
        $display("Inputs: a = %h, b = %h", a, b);

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_ALU);

        #10 $display("ADD  : %h", out_add);
        #10 $display("SUB  : %h", out_sub);
        #10 $display("AND  : %h", out_and);
        #10 $display("OR   : %h", out_or);
        #10 $display("XOR  : %h", out_xor);
        #10 $display("NOR  : %h", out_nor);
        #10 $display("NOT  : %h", out_not);
        #10 $display("SLA  : %h", out_sl);
        #10 $display("SRL  : %h", out_srl);
        #10 $display("SRA  : %h", out_sra);
        #10 $display("INC  : %h", out_inc);
        #10 $display("DEC  : %h", out_dec);
        #10 $display("SLT  : %h", out_slt);
        #10 $display("SGT  : %h", out_sgt);
        #10 $display("LUI  : %h", out_lui);
        #10 $display("HAM  : %h", out_ham);

        #10 $finish;
    end

endmodule