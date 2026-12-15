`timescale 1ns / 1ps
 
module tb_sipo4 ();
    reg  reset, clk, Din;
    wire [3:0] Q;
 
    sipo4 U0 (.reset(reset), .clk(clk), .Din(Din), .Q(Q));
 
    always #50 clk = ~clk;
 
    initial begin
        clk = 0; reset = 0; Din = 0;
        #10  reset = 1;    // 10ns
        #20  reset = 0;    // 30ns
        #90  Din = 1;      // 120ns
        #100 Din = 0;      // 220ns
        #400 Din = 1;      // 620ns
        #100 Din = 0;      // 720ns
        #100 reset = 1;    // 820ns
        #20  reset = 0;    // 840ns
    end
    endmodule
