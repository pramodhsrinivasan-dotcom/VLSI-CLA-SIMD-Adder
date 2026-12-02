// Registered SIMD 8-bit adder (input and output flip-flops, like Fig. 1(i))
module simd_8bit_sync (
    input clk,
    input [7:0] a,
    input [7:0] b,
    input cin,
    input simd_mode,
    output reg [7:0] sum,
    output reg cout0,
    output reg cout1
);
    reg [7:0] a_reg, b_reg;
    reg cin_reg, mode_reg;
    wire [7:0] sum_w;
    wire c0_w, c1_w;

    always @(posedge clk) begin
        a_reg <= a;
        b_reg <= b;
        cin_reg <= cin;
        mode_reg <= simd_mode;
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

    always @(posedge clk) begin
        sum <= sum_w;
        cout0 <= c0_w;
        cout1 <= c1_w;
    end
endmodule
