`timescale 1ns / 1ps

module tb_fulladder1 ();
    reg  [1:0] A, B;
    reg        Cin;
    wire [1:0] S;
    wire       Cout;

    fulladder1 DUT (A, B, Cin, S, Cout); 

    initial begin
        A = 2'b00; B = 2'b00; Cin = 1'b0;    
        #100 A = 2'b01; B = 2'b01; Cin = 1'b0;
        #100 A = 2'b11; B = 2'b01; Cin = 1'b0; 
        #100 A = 2'b11; B = 2'b11; Cin = 1'b1; 
    end
endmodule