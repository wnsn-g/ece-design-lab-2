`timescale 1ns / 1ps
 
module tb_half_adder ();
    reg  A, B;
    wire S, C;
 
    half_adder HA0 (.A(A), .B(B), .S(S), .C(C));
 
    initial begin
        A = 0; B = 0;
        #100 A = 1;
        #100 A = 0; B = 1;
        #100 A = 1;
    end
endmodule
