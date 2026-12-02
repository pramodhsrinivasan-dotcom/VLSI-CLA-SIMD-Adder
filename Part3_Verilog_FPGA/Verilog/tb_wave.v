`timescale 1ns / 1ps
// Testbench for GTKWave waveforms (4-bit CLA)
// iverilog -o tb_wave.vvp cla_verilog.v cla_gate_level.v tb_wave.v
// vvp tb_wave.vvp
// gtkwave tb_wave.vcd cla_wave.gtkw
module tb_wave;
    reg        clk = 0;
    reg  [3:0] a = 0, b = 0;
    reg        c0 = 0;

    // behavioural model
    wire [3:0] sum_beh;  wire cout_beh;
    cla_4bit       u_beh (.a(a), .b(b), .cin(c0), .sum(sum_beh), .cout(cout_beh));
    // gate-level model
    wire [3:0] sum_gate; wire cout_gate;
    cla_4bit_gates u_gate (.a(a), .b(b), .c0(c0), .s(sum_gate), .c4(cout_gate));
    // registered model
    wire [3:0] sum_reg;  wire cout_reg;
    cla_4bit_gates_sync u_reg (.clk(clk), .a(a), .b(b), .c0(c0), .s(sum_reg), .c4(cout_reg));

    // {cout, sum} as one number
    wire [4:0] expected   = a + b + c0;
    wire [4:0] result_beh  = {cout_beh,  sum_beh};
    wire [4:0] result_gate = {cout_gate, sum_gate};
    wire [4:0] result_reg  = {cout_reg,  sum_reg};
    wire       match = (result_beh == expected) && (result_gate == expected);

    // internal signals
    wire [3:0] p = u_gate.p;
    wire [3:0] g = u_gate.g;
    wire c1 = u_gate.c1, c2 = u_gate.c2, c3 = u_gate.c3;

    always #5 clk = ~clk;

    task apply(input [3:0] ta, input [3:0] tb, input tc);
        begin
            @(negedge clk); a = ta; b = tb; c0 = tc;
        end
    endtask

    initial begin
        $dumpfile("tb_wave.vcd");
        $dumpvars(0, tb_wave);
        apply(4'd11, 4'd6,  1'b0);   // 17
        apply(4'd15, 4'd0,  1'b0);   // 15
        apply(4'd15, 4'd0,  1'b1);   // 16, worst case
        apply(4'd15, 4'd0,  1'b0);   // 15
        apply(4'd7,  4'd8,  1'b1);   // 16
        apply(4'd5,  4'd3,  1'b0);   // 8
        apply(4'd15, 4'd15, 1'b1);   // 31
        apply(4'd0,  4'd0,  1'b0);   // 0
        @(negedge clk); @(negedge clk); @(negedge clk);
        $finish;
    end
endmodule
