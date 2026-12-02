// Quick check of boolean_top with small dividers
`timescale 1ns/1ps
module tb_boolean_top;
    reg clk = 0;
    reg [15:0] sw = 0;
    reg [3:0] btn = 0;
    wire [15:0] led;
    wire [7:0] tp;
    integer errors = 0, checks = 0;

    boolean_top #(.SLOW_DIV(6), .FAST_DIV(3), .BTN_DIV(4)) dut (
        .clk(clk), .sw(sw), .btn(btn), .led(led), .tp(tp)
    );

    always #5 clk = ~clk;

    // expected result from the input registers at each tick
    reg [7:0] exp_sum;
    reg exp_c0, exp_c1, pending = 0;
    reg [4:0] lo, hi;
    reg [8:0] full;
    always @(posedge clk) begin
        if (pending) begin
            checks = checks + 1;
            if (dut.sum !== exp_sum || dut.cout0 !== exp_c0 || dut.cout1 !== exp_c1) begin
                errors = errors + 1;
                $display("ERR t=%0t sum=%h c0=%b c1=%b exp %h %b %b", $time, dut.sum, dut.cout0, dut.cout1, exp_sum, exp_c0, exp_c1);
            end
        end
        if (dut.tick) begin
            lo   = dut.a_reg[3:0] + dut.b_reg[3:0] + dut.cin_reg;
            full = dut.a_reg + dut.b_reg + dut.cin_reg;
            if (dut.mode_reg) begin
                hi = dut.a_reg[7:4] + dut.b_reg[7:4];
                exp_sum <= {hi[3:0], lo[3:0]};
                exp_c1  <= hi[4];
            end else begin
                exp_sum <= full[7:0];
                exp_c1  <= full[8];
            end
            exp_c0  <= lo[4];
            pending <= 1;
        end else begin
            pending <= 0;
        end
    end

    task press(input integer i);
        begin
            btn[i] = 1; repeat (20) @(posedge clk);
            btn[i] = 0; repeat (20) @(posedge clk);
        end
    endtask

    integer k;
    initial begin
        sw = 16'h00FF;                 // A = FF, B = 00, Cin auto
        repeat (200) @(posedge clk);
        press(0);                      // SIMD mode on
        repeat (200) @(posedge clk);
        if (led[15] !== 1'b1) begin errors = errors + 1; $display("ERR mode LED"); end
        press(3);                      // fast
        for (k = 0; k < 40; k = k + 1) begin
            sw = $random;
            repeat (25) @(posedge clk);
        end
        press(0);                      // back to 8-bit mode
        press(1);                      // Cin manual
        for (k = 0; k < 40; k = k + 1) begin
            sw = $random;
            if (k % 5 == 0) press(2);  // flip manual Cin
            repeat (25) @(posedge clk);
        end
        $display("boolean_top: %0d checks, %0d errors", checks, errors);
        $finish;
    end
endmodule
