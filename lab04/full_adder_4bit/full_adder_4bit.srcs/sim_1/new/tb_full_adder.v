`timescale 1ns / 1ps
 
module tb_full_adder ();
    reg  A, B, Cin;
    wire S, Cout;
 
    full_adder FA0 (.A(A), .B(B), .Cin(Cin), .S(S), .Cout(Cout));
 
    initial begin
        A = 0; B = 0; Cin = 0;        
        #100 A = 1; B = 0; Cin = 0; 
        #100 A = 1; B = 1; Cin = 0;  
        #100 A = 1; B = 1; Cin = 1;   
    end
endmodule
