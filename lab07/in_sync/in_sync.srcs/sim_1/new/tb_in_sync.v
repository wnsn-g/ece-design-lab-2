`timescale 1ns / 1ps
 
module tb_in_sync ();
    reg  clk, in_sw;
    wire in_sync;
 
    in_sync U0 (.clk(clk), .in_sw(in_sw), .in_sync(in_sync));
 
    initial begin
        clk = 0; in_sw = 0;
        #125 in_sw = 1;      // 125ns
        #555 in_sw = 0;      // 680ns
    end
 
    always #50 clk = ~clk;
endmodule
