// 4-bit Carry Look Ahead Adder and 8-bit SIMD Reconfigurable Adder
module cla_4bit (
    input [3:0] a,
    input [3:0] b,
    input cin,
    output [3:0] sum,
    output cout
);
    wire [3:0] p, g;
    wire c1, c2, c3;

    assign p = a ^ b;
    assign g = a & b;

    assign c1 = g[0] | (p[0] & cin);
    assign c2 = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
    assign c3 = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
    assign cout = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & cin);

    assign sum[0] = p[0] ^ cin;
    assign sum[1] = p[1] ^ c1;
    assign sum[2] = p[2] ^ c2;
    assign sum[3] = p[3] ^ c3;
endmodule

module cla_4bit_sync (
    input clk,
    input [3:0] a,
    input [3:0] b,
    input cin,
    output reg [3:0] sum,
    output reg cout
);
    reg [3:0] a_reg, b_reg;
    reg cin_reg;
    wire [3:0] sum_w;
    wire cout_w;

    always @(posedge clk) begin
        a_reg <= a;
        b_reg <= b;
        cin_reg <= cin;
    end

    cla_4bit u_cla (
        .a(a_reg),
        .b(b_reg),
        .cin(cin_reg),
        .sum(sum_w),
        .cout(cout_w)
    );

    always @(posedge clk) begin
        sum <= sum_w;
        cout <= cout_w;
    end
endmodule

module simd_8bit_cla (
    input [7:0] a,
    input [7:0] b,
    input cin,
    input simd_mode,
    output [7:0] sum,
    output cout0,
    output cout1
);
    wire c4_raw;
    wire cin1;

    // carry gate
    assign cin1 = c4_raw & (~simd_mode);
    assign cout0 = c4_raw;

    cla_4bit cla0 (
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(cin),
        .sum(sum[3:0]),
        .cout(c4_raw)
    );

    cla_4bit cla1 (
        .a(a[7:4]),
        .b(b[7:4]),
        .cin(cin1),
        .sum(sum[7:4]),
        .cout(cout1)
    );
endmodule

