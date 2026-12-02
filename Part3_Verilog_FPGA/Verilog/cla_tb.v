`timescale 1ns / 1ps

module cla_tb;
    reg [7:0] a, b;
    reg cin, simd_mode;
    wire [7:0] sum_simd;
    wire cout0_simd, cout1_simd;

    reg clk;
    wire [3:0] sum_sync;
    wire cout_sync;

    // Instantiate 4-bit synchronous CLA (Part 1)
    cla_4bit_sync u_cla4_sync (
        .clk(clk),
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(cin),
        .sum(sum_sync),
        .cout(cout_sync)
    );

    // Instantiate 8-bit SIMD reconfigurable CLA (Part 2)
    simd_8bit_cla u_simd8 (
        .a(a),
        .b(b),
        .cin(cin),
        .simd_mode(simd_mode),
        .sum(sum_simd),
        .cout0(cout0_simd),
        .cout1(cout1_simd)
    );

    always #2 clk = ~clk;

    initial begin
        $dumpfile("cla_waves.vcd");
        $dumpvars(0, cla_tb);

        clk = 0;
        simd_mode = 0;
        a = 8'h00; b = 8'h00; cin = 0;

        // Test 1: 8-bit Mode (SIMD_MODE = 0)
        #3 a = 8'h05; b = 8'h03; cin = 0; // 5 + 3 = 8
        #4 $display("Mode=%b | A=%h B=%h Cin=%b | Sum=%h Cout0=%b Cout1=%b | Sync4_Sum=%h Sync4_Cout=%b",
                    simd_mode, a, b, cin, sum_simd, cout0_simd, cout1_simd, sum_sync, cout_sync);

        // worst case: 0xFF + 0x00 + 1
        a = 8'hFF; b = 8'h00; cin = 1;
        #4 $display("Mode=%b | A=%h B=%h Cin=%b | Sum=%h Cout0=%b Cout1=%b | Sync4_Sum=%h Sync4_Cout=%b",
                    simd_mode, a, b, cin, sum_simd, cout0_simd, cout1_simd, sum_sync, cout_sync);

        // carry into upper half: 0x1F + 0x01
        a = 8'h1F; b = 8'h01; cin = 0;
        #4 $display("Mode=%b | A=%h B=%h Cin=%b | Sum=%h Cout0=%b Cout1=%b | Sync4_Sum=%h Sync4_Cout=%b",
                    simd_mode, a, b, cin, sum_simd, cout0_simd, cout1_simd, sum_sync, cout_sync);

        // Test 2: dual 4-bit mode
        // 0x1F + 0x01: low half 0, carry blocked, high half 1
        simd_mode = 1;
        a = 8'h1F; b = 8'h01; cin = 0;
        #4 $display("Mode=%b | A=%h B=%h Cin=%b | Sum=%h Cout0=%b Cout1=%b (Dual 4-bit: lower=F+1=0, upper=1+0=1)",
                    simd_mode, a, b, cin, sum_simd, cout0_simd, cout1_simd);

        // 0x79 + 0x58: high 7+5 = C, low 9+8 = 1 with carry
        a = 8'h79; b = 8'h58; cin = 0;
        #4 $display("Mode=%b | A=%h B=%h Cin=%b | Sum=%h Cout0=%b Cout1=%b (Dual 4-bit: lower=9+8=1, upper=7+5=C)",
                    simd_mode, a, b, cin, sum_simd, cout0_simd, cout1_simd);

        #4 $finish;
    end
endmodule

