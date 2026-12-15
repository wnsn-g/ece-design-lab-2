`timescale 1ns / 1ps
 
module tb_p_transfer4 ();
    reg  [3:0] Din;
    reg        clk;
    wire [3:0] A, B;
 
    p_transfer4 U0 (.Din(Din), .clk(clk), .A(A), .B(B));
 
    always #50 clk = ~clk;
 
    initial begin
        clk = 0; Din = 4'b0000;
        #220 Din = 4'b1100;   // 220ns
        #300 Din = 4'b0101;   // 520ns
        #200 Din = 4'b0111;   // 720ns
    end
endmodule
