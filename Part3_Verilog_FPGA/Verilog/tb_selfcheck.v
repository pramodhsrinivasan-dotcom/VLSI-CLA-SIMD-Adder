`timescale 1ns / 1ps
// Testbench: checks every input combination against a + b + cin
// Test 1: 4-bit CLA, 512 inputs
// Test 2: registered 4-bit CLA, 512 inputs, result checked 2 clocks later
// Test 3: 8-bit SIMD adder, both modes, 262144 inputs
module tb_selfcheck;
    integer i, j, k, m, errors, checks;

    // Test 1
    reg  [3:0] a4, b4;
    reg        c4in;
    wire [3:0] s_beh, s_gate;
    wire       co_beh, co_gate;
    cla_4bit       u_beh  (.a(a4), .b(b4), .cin(c4in), .sum(s_beh),  .cout(co_beh));
    cla_4bit_gates u_gate (.a(a4), .b(b4), .c0(c4in),  .s(s_gate),   .c4(co_gate));

    // Test 2
    reg        clk;
    reg  [3:0] ra, rb;
    reg        rc;
    wire [3:0] rs;
    wire       rco;
    reg  [4:0] exp_pipe [0:2];   // expected values, delayed by 2 clocks
    cla_4bit_gates_sync u_sync (.clk(clk), .a(ra), .b(rb), .c0(rc), .s(rs), .c4(rco));
    always #5 clk = ~clk;

    // Test 3
    reg  [7:0] a8, b8;
    reg        c8, mode;
    wire [7:0] sum_beh, sum_gate;
    wire       c0b, c1b, c0g, c1g;
    reg  [8:0] exp8;
    reg  [4:0] exp_lo, exp_hi;
    simd_8bit_cla   u_simd_beh  (.a(a8), .b(b8), .cin(c8), .simd_mode(mode),
                                 .sum(sum_beh),  .cout0(c0b), .cout1(c1b));
    simd_8bit_gates u_simd_gate (.a(a8), .b(b8), .cin(c8), .simd_mode(mode),
                                 .sum(sum_gate), .cout0(c0g), .cout1(c1g));

    initial begin
        errors = 0; checks = 0;

        // Test 1
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    a4 = i; b4 = j; c4in = k; #1;
                    checks = checks + 1;
                    if ({co_beh, s_beh} !== i + j + k || {co_gate, s_gate} !== i + j + k) begin
                        errors = errors + 1;
                        $display("FAIL T1 %0d+%0d+%0d: beh=%0d gate=%0d", i, j, k,
                                 {co_beh, s_beh}, {co_gate, s_gate});
                    end
                end
        $display("Test 1  4-bit CLA (behavioural + gate-level): %0d inputs, errors = %0d", checks, errors);

        // Test 2
        clk = 0; ra = 0; rb = 0; rc = 0;
        m = 0;
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    @(negedge clk);                    // new inputs on falling edge
                    ra = i; rb = j; rc = k;
                    exp_pipe[2] = exp_pipe[1];
                    exp_pipe[1] = exp_pipe[0];
                    exp_pipe[0] = i + j + k;
                    m = m + 1;
                    if (m > 2) begin                   // check result from 2 clocks ago
                        checks = checks + 1;
                        if ({rco, rs} !== exp_pipe[2]) begin
                            errors = errors + 1;
                            $display("FAIL T2 at %0t: got %0d expected %0d", $time, {rco, rs}, exp_pipe[2]);
                        end
                    end
                end
        // last two results
        repeat (2) begin
            @(negedge clk);
            exp_pipe[2] = exp_pipe[1]; exp_pipe[1] = exp_pipe[0];
            checks = checks + 1;
            if ({rco, rs} !== exp_pipe[2]) begin
                errors = errors + 1;
                $display("FAIL T2 flush: got %0d expected %0d", {rco, rs}, exp_pipe[2]);
            end
        end
        $display("Test 2  registered 4-bit CLA (2-cycle latency): 512 results checked, total errors = %0d", errors);

        // Test 3
        for (m = 0; m < 2; m = m + 1)
            for (k = 0; k < 2; k = k + 1)
                for (i = 0; i < 256; i = i + 1)
                    for (j = 0; j < 256; j = j + 1) begin
                        a8 = i; b8 = j; c8 = k; mode = m; #1;
                        checks = checks + 1;
                        if (m == 0) begin
                            exp8 = i + j + k;
                            if ({c1b, sum_beh} !== exp8 || {c1g, sum_gate} !== exp8) begin
                                errors = errors + 1;
                                if (errors < 20) $display("FAIL T3 mode0 %h+%h+%0d", a8, b8, c8);
                            end
                        end else begin
                            exp_lo = a8[3:0] + b8[3:0] + k;
                            exp_hi = a8[7:4] + b8[7:4];        // no carry between halves
                            if ({c0b, sum_beh[3:0]} !== exp_lo || {c1b, sum_beh[7:4]} !== exp_hi ||
                                {c0g, sum_gate[3:0]} !== exp_lo || {c1g, sum_gate[7:4]} !== exp_hi) begin
                                errors = errors + 1;
                                if (errors < 20) $display("FAIL T3 mode1 %h+%h+%0d", a8, b8, c8);
                            end
                        end
                    end
        $display("Test 3  SIMD 8-bit adder, both modes (behavioural + gate-level): 262144 inputs");
        $display("------------------------------------------------------------");
        $display("TOTAL checks = %0d, errors = %0d", checks, errors);
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("SOME TESTS FAILED");
        $finish;
    end
endmodule
