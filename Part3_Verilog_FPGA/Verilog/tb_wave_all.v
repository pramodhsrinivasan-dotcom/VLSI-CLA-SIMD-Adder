`timescale 1ns / 1ps
// All 512 inputs on the registered 4-bit CLA, with waveforms
// iverilog -o tb_wave_all.vvp cla_verilog.v cla_gate_level.v tb_wave_all.v
// vvp tb_wave_all.vvp
// gtkwave tb_wave_all.vcd cla_wave_all.gtkw
module tb_wave_all;
    reg        clk = 0;
    reg  [3:0] a = 0, b = 0;
    reg        cin = 0;
    wire [3:0] sum;
    wire       cout;
    wire [4:0] result = {cout, sum};
    integer    i, j, k, test = 0, errors = 0;

    cla_4bit_gates_sync dut (.clk(clk), .a(a), .b(b), .c0(cin), .s(sum), .c4(cout));

    // expected value goes through two registers, like the adder
    wire [4:0] exp_in = a + b + cin;
    reg  [4:0] exp_q1 = 0, expected = 0;
    always @(posedge clk) begin
        exp_q1   <= exp_in;
        expected <= exp_q1;
    end

    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_wave_all.vcd");
        $dumpvars(0, tb_wave_all);
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    @(negedge clk);
                    if (test > 2 && {cout, sum} !== expected) errors = errors + 1;
                    a = i; b = j; cin = k;
                    test = test + 1;
                end
        repeat (3) begin
            @(negedge clk);
            if ({cout, sum} !== expected) errors = errors + 1;
        end
        $display("512 tests, errors = %0d", errors);
        $finish;
    end
endmodule
