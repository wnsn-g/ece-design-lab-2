
`timescale 1ns / 1ps
 
module tb_encoder2 ();
    reg  [3:0] A;
    wire [1:0] Y;
 
    encoder2 U0 (.A(A), .Y(Y));
 
    initial begin
        A = 4'b0001;
        #100 A = 4'b0010;
        #100 A = 4'b0100;
        #100 A = 4'b1000;
    end
endmodule

