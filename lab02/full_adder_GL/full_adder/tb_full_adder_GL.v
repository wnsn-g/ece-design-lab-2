`timescale 1ns / 1ps

module tb_full_adder_DF2();
    reg  A, B, Cin;
    wire Cout, S;
    
    full_adder_DF2  DUT (A, B, Cin, S, Cout);
    
    initial begin
    A = 0; B = 0; Cin = 0;
    end
    always #100 A = ~ A;
    always #200 B = ~ B;
    always #400 Cin = ~ Cin;

endmodule
