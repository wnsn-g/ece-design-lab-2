`timescale 1ns / 1ps
 
module tb_mux ();
    reg  [1:0] A, B;
    reg        S;
    wire [1:0] Q;
 
    mux U0 (.A(A), .B(B), .S(S), .Q(Q));
 
    initial begin
        A = 2'b00; B = 2'b11; S = 1'b0;   
        #100 S = 1'b1;        
        #100 A = 2'b10; B = 2'b01; S = 1'b0;   
        #100 S = 1'b1;        
    end
endmodule

