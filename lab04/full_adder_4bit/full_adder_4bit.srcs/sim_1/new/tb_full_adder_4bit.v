`timescale 1ns / 1ps
 
module tb_full_adder_4bit ();
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] S;
    wire       Cout;
 
    full_adder_4bit U0 (.A(A), .B(B), .Cin(Cin), .S(S), .Cout(Cout));
 
    initial begin
        A = 4'b0000; B = 4'b0000; Cin = 1'b0;
        #100 A = 4'b0111; B = 4'b1000; Cin = 1'b0;
        #100 A = 4'b0111; B = 4'b1000; Cin = 1'b1;
    end
 
    initial
        $monitor($time, " A=%b, B=%b, Cin=%b, Cout=%b, S=%b",
                 A, B, Cin, Cout, S);
endmodule

