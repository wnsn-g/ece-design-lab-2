`timescale 1ns / 1ps
 
module tb_edge_dff();
 
    reg  d, clk, clear;
    wire q, qbar;
 
    edge_dff DUT (d, clk, clear, q, qbar);
 
    initial begin
        d = 0; clk = 0; clear = 0;
    end
    initial
        forever #50 clk = ~clk;
    initial
        forever #220 d = ~d;
    initial begin
        #320 clear = 1;
        #200 clear = 0;
        #220 clear = 1;
        #65  clear = 0;
    end 
endmodule
 