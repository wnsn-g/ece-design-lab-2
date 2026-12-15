`timescale 1ns / 1ps
 
module tb_decoder38 ();
    reg        C, B, A;
    wire [7:0] O;
    integer    i;
 
    decoder38 U0 (.C(C), .B(B), .A(A), .O(O));
 
    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            {C, B, A} = i;
            #100;
        end
    end
endmodule
