`timescale 1ns / 1ps
 
module tb_decoder ();
    reg  [1:0] A;
    wire [3:0] Y;
 
    decoder U0 (.A(A), .Y(Y));
 
    initial begin
        A = 2'b00;
        #100 A = 2'b01;
        #100 A = 2'b10;
        #100 A = 2'b11;
    end
endmodule
