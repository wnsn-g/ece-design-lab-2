`timescale 1ns / 1ps

module tb_bin2bcd ();
    reg  clk_1k;
    reg  [7:0] binary;
    wire [7:0] seg_com, seg_data;

    bin2bcd U0 (.clk_1k(clk_1k), .binary(binary),
                .seg_com(seg_com), .seg_data(seg_data));

    always #10 clk_1k = ~clk_1k;

    initial begin
        clk_1k = 0;
        binary = 8'b0111_1111;        //  127
        #80 binary = 8'b0100_0000;    //   64
        #80 binary = 8'b0000_0001;    //    1
        #80 binary = 8'b0000_0000;    //    0
        #80 binary = 8'b1111_1111;    //   -1
        #80 binary = 8'b1100_0000;    //  -64
        #80 binary = 8'b1000_0001;    // -127
        #80 binary = 8'b1000_0000;    // -128
        #80 $finish;
    end
endmodule