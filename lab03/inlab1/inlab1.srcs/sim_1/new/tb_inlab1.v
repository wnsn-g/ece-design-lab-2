`timescale 1ns/1ps

module tb_nlab1;

    reg  A, B;
    wire X, Y, Z;

    inlab1 U0 ( A, B, X, Y, Z);

    initial begin
    A = 0; B = 0;
    #100 A = 1;
    #100 A = 0; B = 1;
    #100 A = 1;
    end

endmodule