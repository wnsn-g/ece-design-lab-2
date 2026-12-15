`timescale 1ns / 1ps
 
module tb_clk_divider ();
    reg  clk, reset;
    wire clk1, clk2, clk4, clk8;
 
    clk_divider U0 (.clk(clk), .reset(reset),
                    .clk1(clk1), .clk2(clk2), .clk4(clk4), .clk8(clk8));
 
    always #50 clk = ~clk;
 
    initial begin
        clk = 0; reset = 0;
        #10 reset = 1;
        #20 reset = 0;
        #2000 $finish;
    end
endmodule
