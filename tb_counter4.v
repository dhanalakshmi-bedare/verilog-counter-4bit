`timescale 1ns / 1ps

module tb_counter4;
    reg        clk, rst, en, up;
    wire [3:0] q;
    integer    errors;

    counter4 uut (.clk(clk), .rst(rst), .en(en), .up(up), .q(q));

    always #5 clk = ~clk;

    initial begin
        errors = 0;
        clk = 0;
        rst = 1;
        en = 0;
        up = 1;
        $display("=== Project 8: 4-bit Up/Down Counter ===");
        #12;
        rst = 0;
        en = 1;
        up = 1;
        repeat (5) @(posedge clk);
        #1;
        if (q !== 4'd5) errors = errors + 1;
        $display("after 5 up counts q=%0d", q);
        up = 0;
        repeat (2) @(posedge clk);
        #1;
        if (q !== 4'd3) errors = errors + 1;
        $display("after 2 down counts q=%0d", q);
        en = 0;
        @(posedge clk); #1;
        if (q !== 4'd3) errors = errors + 1;
        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
