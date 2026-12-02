`timescale 1ns / 1ps
// SIMD 8-bit adder in both modes, with waveforms
// iverilog -o tb_wave_simd.vvp cla_verilog.v cla_gate_level.v tb_wave_simd.v
// vvp tb_wave_simd.vvp
// gtkwave tb_wave_simd.vcd cla_wave_simd.gtkw
module tb_wave_simd;
    reg  [7:0] a = 0, b = 0;
    reg        cin = 0, simd_mode = 0;
    reg  [3:0] test = 0;

    wire [7:0] sum_beh, sum_gate;
    wire       cout0, cout1, cout0_g, cout1_g;
    simd_8bit_cla   u_beh  (.a(a), .b(b), .cin(cin), .simd_mode(simd_mode),
                            .sum(sum_beh), .cout0(cout0), .cout1(cout1));
    simd_8bit_gates u_gate (.a(a), .b(b), .cin(cin), .simd_mode(simd_mode),
                            .sum(sum_gate), .cout0(cout0_g), .cout1(cout1_g));

    // expected results
    wire [8:0] exp8   = a + b + cin;                 // mode 0
    wire [4:0] exp_lo = a[3:0] + b[3:0] + cin;       // mode 1, low half
    wire [4:0] exp_hi = a[7:4] + b[7:4];             // mode 1, high half
    wire match = simd_mode ?
        ({cout0, sum_beh[3:0]} == exp_lo && {cout1, sum_beh[7:4]} == exp_hi && sum_gate == sum_beh)
      : ({cout1, sum_beh} == exp8 && sum_gate == sum_beh);

    task apply(input m, input [7:0] ta, input [7:0] tb, input tc);
        begin
            #10 simd_mode = m; a = ta; b = tb; cin = tc; test = test + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_wave_simd.vcd");
        $dumpvars(0, tb_wave_simd);
        apply(0, 8'hFF, 8'h00, 0);   // 0FF
        apply(0, 8'hFF, 8'h00, 1);   // 100, carry through both halves
        apply(1, 8'hFF, 8'h00, 1);   // low 0 (cout0 1), high F
        apply(0, 8'h0F, 8'h01, 0);   // 010, carry into high half
        apply(1, 8'h0F, 8'h01, 0);   // low 0 (cout0 1), high 0
        apply(1, 8'h88, 8'h88, 0);   // both halves overflow
        apply(0, 8'h88, 8'h88, 0);   // 110
        apply(0, 8'h7C, 8'h35, 1);   // 0B2
        apply(1, 8'h7C, 8'h35, 1);   // high A, low 2 (cout0 1)
        #10 $finish;
    end
endmodule
