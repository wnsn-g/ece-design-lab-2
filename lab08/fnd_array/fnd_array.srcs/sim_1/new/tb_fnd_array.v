`timescale 1ns / 1ps

module tb_fnd_array ();
    reg  clk_1k;
    wire [7:0] seg_com, seg_data;

    fnd_array U0 (.clk_1k(clk_1k), .seg_com(seg_com), .seg_data(seg_data));

    always #50 clk_1k = ~clk_1k;

    initial begin
        clk_1k = 0;
        #1000 $finish;
    end
endmodule