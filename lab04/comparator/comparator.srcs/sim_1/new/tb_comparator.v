`timescale 1ns / 1ps

module tb_comparator ();
    reg  signed [3:0] A, B;
    wire AGB, EQ, ALB;

    comparator U0 (.A(A), .B(B), .AGB(AGB), .EQ(EQ), .ALB(ALB));

    initial begin
        A = 4'b0000; B = 4'b0000;
        #100 A = 4'b0100; B = 4'b1111;
        #100 A = 4'b1000; B = 4'b0001;
        #100 A = 4'b1000; B = 4'b0000;
    end

    initial
        $monitor($time, " A=%b(%d), B=%b(%d), AGB=%b, EQ=%b, ALB=%b",
                 A, A, B, B, AGB, EQ, ALB);
endmodule