`timescale 1ns / 1ps
 
module tb_lfsr5 ();
    reg  clk, reset;
    wire [0:4] Q;
 
    lfsr5 U0 (.clk(clk), .reset(reset), .Q(Q));
 
    always #50 clk = ~clk;
 
    initial begin
        clk = 0; reset = 0;
        #10 reset = 1;
        #20 reset = 0;
        #1000 $finish;
    end
endmodule
