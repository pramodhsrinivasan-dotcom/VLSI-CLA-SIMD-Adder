// 4-bit CLA, gate level (same gates as the schematic)
// P/G: 4 xor, 4 and (nand + not)
// Carry: 4 not + 14 nand
// Sum: 4 xor
module cla_4bit_gates (
    input  [3:0] a,
    input  [3:0] b,
    input        c0,
    output [3:0] s,
    output       c4
);
    wire [3:0] p, g, g_n, g_b;
    wire c1, c2, c3;
    wire t11, t21, t22, t31, t32, t33, t41, t42, t43, t44;

    // P/G block
    xor  xp0 (p[0], a[0], b[0]);
    xor  xp1 (p[1], a[1], b[1]);
    xor  xp2 (p[2], a[2], b[2]);
    xor  xp3 (p[3], a[3], b[3]);
    nand ag0_n (g_n[0], a[0], b[0]);  not ag0_i (g[0], g_n[0]);
    nand ag1_n (g_n[1], a[1], b[1]);  not ag1_i (g[1], g_n[1]);
    nand ag2_n (g_n[2], a[2], b[2]);  not ag2_i (g[2], g_n[2]);
    nand ag3_n (g_n[3], a[3], b[3]);  not ag3_i (g[3], g_n[3]);

    // Carry block
    not  inv_g0 (g_b[0], g[0]);
    not  inv_g1 (g_b[1], g[1]);
    not  inv_g2 (g_b[2], g[2]);
    not  inv_g3 (g_b[3], g[3]);
    // C1 = G0 + P0.C0
    nand n_t_c1_1 (t11, p[0], c0);
    nand n_c1     (c1,  g_b[0], t11);
    // C2 = G1 + P1.G0 + P1.P0.C0
    nand n_t_c2_1 (t21, p[1], g[0]);
    nand n_t_c2_2 (t22, p[1], p[0], c0);
    nand n_c2     (c2,  g_b[1], t21, t22);
    // C3 = G2 + P2.G1 + P2.P1.G0 + P2.P1.P0.C0
    nand n_t_c3_1 (t31, p[2], g[1]);
    nand n_t_c3_2 (t32, p[2], p[1], g[0]);
    nand n_t_c3_3 (t33, p[2], p[1], p[0], c0);
    nand n_c3     (c3,  g_b[2], t31, t32, t33);
    // C4 = G3 + P3.G2 + P3.P2.G1 + P3.P2.P1.G0 + P3.P2.P1.P0.C0
    nand n_t_c4_1 (t41, p[3], g[2]);
    nand n_t_c4_2 (t42, p[3], p[2], g[1]);
    nand n_t_c4_3 (t43, p[3], p[2], p[1], g[0]);
    nand n_t_c4_4 (t44, p[3], p[2], p[1], p[0], c0);
    nand n_c4     (c4,  g_b[3], t41, t42, t43, t44);

    // Sum block
    xor  xs0 (s[0], p[0], c0);
    xor  xs1 (s[1], p[1], c1);
    xor  xs2 (s[2], p[2], c2);
    xor  xs3 (s[3], p[3], c3);
endmodule

// 4-bit CLA with input and output registers
module cla_4bit_gates_sync (
    input            clk,
    input      [3:0] a,
    input      [3:0] b,
    input            c0,
    output reg [3:0] s,
    output reg       c4
);
    reg  [3:0] a_q, b_q;
    reg        c0_q;
    wire [3:0] s_d;
    wire       c4_d;

    always @(posedge clk) begin
        a_q  <= a;
        b_q  <= b;
        c0_q <= c0;
    end

    cla_4bit_gates u_core (.a(a_q), .b(b_q), .c0(c0_q), .s(s_d), .c4(c4_d));

    always @(posedge clk) begin
        s  <= s_d;
        c4 <= c4_d;
    end
endmodule

// 8-bit SIMD adder: two 4-bit CLAs and a carry gate
module simd_8bit_gates (
    input  [7:0] a,
    input  [7:0] b,
    input        cin,
    input        simd_mode,
    output [7:0] sum,
    output       cout0,
    output       cout1
);
    wire simd_b, and_n, cin1;

    cla_4bit_gates lane0 (.a(a[3:0]), .b(b[3:0]), .c0(cin),  .s(sum[3:0]), .c4(cout0));
    not  inv_m  (simd_b, simd_mode);
    nand and_g_n(and_n, cout0, simd_b);
    not  and_g_i(cin1, and_n);  // cin1 = cout0 & ~simd_mode
    cla_4bit_gates lane1 (.a(a[7:4]), .b(b[7:4]), .c0(cin1), .s(sum[7:4]), .c4(cout1));
endmodule
