// Boolean board top for the SIMD 8-bit adder (Spartan-7 XC7S50)
// sw[7:0] = A, sw[15:8] = B
// btn0: toggle SIMD_MODE   btn1: Cin auto-toggle on/off
// btn2: toggle manual Cin  btn3: slow (4 Hz) / fast (1 kHz) adder clock
// Auto Cin flips every 4 adder clocks, so the 1-clock output delay is visible
// LEDs: [7:0] sum, [8] cout0, [9] cout1, [10] Cin of shown sum,
//       [13] fast, [14] Cin auto, [15] SIMD_MODE
// Scope test points on PmodA:
//   pin1 Cin  pin2 S3  pin3 Cout0  pin4 Cout1
//   pin7 S7   pin8 S4  pin9 SIMD_MODE  pin10 adder clock (1 kHz fast / 4 Hz slow)
module boolean_top #(
    parameter SLOW_DIV = 25_000_000,  // 100 MHz / 25e6 = 4 Hz
    parameter FAST_DIV = 100_000,     // 100 MHz / 1e5  = 1 kHz
    parameter BTN_DIV  = 1_000_000    // buttons sampled every 10 ms
) (
    input clk,
    input [15:0] sw,
    input [3:0] btn,
    output [15:0] led,
    output [7:0] tp
);
    // control state
    reg mode_sel = 1'b0;
    reg cin_auto = 1'b1;
    reg cin_man  = 1'b0;
    reg fast     = 1'b0;

    // adder clock enable
    reg [25:0] div_cnt = 0;
    reg tick = 1'b0;
    reg adder_clk = 1'b0;  // 50% square wave for the scope, rises when the adder updates
    always @(posedge clk) begin
        if (div_cnt >= (fast ? FAST_DIV - 1 : SLOW_DIV - 1)) begin
            div_cnt <= 0;
            tick <= 1'b1;
        end else begin
            div_cnt <= div_cnt + 1;
            tick <= 1'b0;
        end
        adder_clk <= (div_cnt < (fast ? FAST_DIV / 2 : SLOW_DIV / 2));
    end

    // button sync, debounce by slow sampling, rising-edge detect
    reg [3:0] btn_meta = 0, btn_sync = 0, btn_prev = 0, press = 0;
    reg [19:0] btn_cnt = 0;
    always @(posedge clk) begin
        btn_meta <= btn;
        btn_sync <= btn_meta;
        press <= 4'b0;
        if (btn_cnt >= BTN_DIV - 1) begin
            btn_cnt <= 0;
            btn_prev <= btn_sync;
            press <= btn_sync & ~btn_prev;
        end else begin
            btn_cnt <= btn_cnt + 1;
        end
    end

    always @(posedge clk) begin
        if (press[0]) mode_sel <= ~mode_sel;
        if (press[1]) cin_auto <= ~cin_auto;
        if (press[2]) cin_man  <= ~cin_man;
        if (press[3]) fast     <= ~fast;
    end

    // input registers -> simd_8bit_cla -> output registers (as in Fig. 1(i))
    reg [7:0] a_reg = 0, b_reg = 0;
    reg cin_reg = 1'b0, mode_reg = 1'b0;
    reg [7:0] sum = 0;
    reg cout0 = 1'b0, cout1 = 1'b0, cin_shown = 1'b0;
    wire [7:0] sum_w;
    wire c0_w, c1_w;
    reg [1:0] cin_cnt = 0;

    always @(posedge clk) begin
        if (tick) begin
            cin_cnt   <= cin_cnt + 1;
            a_reg     <= sw[7:0];
            b_reg     <= sw[15:8];
            cin_reg   <= cin_auto ? (cin_cnt == 2'd3 ? ~cin_reg : cin_reg) : cin_man;
            mode_reg  <= mode_sel;
            sum       <= sum_w;
            cout0     <= c0_w;
            cout1     <= c1_w;
            cin_shown <= cin_reg;
        end
    end

    simd_8bit_cla u_simd (
        .a(a_reg),
        .b(b_reg),
        .cin(cin_reg),
        .simd_mode(mode_reg),
        .sum(sum_w),
        .cout0(c0_w),
        .cout1(c1_w)
    );

    assign led = {mode_sel, cin_auto, fast, 2'b00, cin_shown, cout1, cout0, sum};
    assign tp  = {adder_clk, mode_reg, sum[4], sum[7], cout1, cout0, sum[3], cin_reg};
endmodule
