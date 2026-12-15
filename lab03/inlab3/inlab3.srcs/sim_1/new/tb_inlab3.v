`timescale 1ns/1ps

module tb_inlab3;

    reg  [3:0] A, B;
    wire [3:0] Y;

    inlab3 U0 ( A, B, Y );

    initial begin
        A = 4'b0011; B = 4'b0101;
        #100 A = 4'b1010; B = 4'b0101;
        #100 A = 4'b1111; B = 4'b1111;
        #100 A = 4'b0000; B = 4'b1111;
        #100 $finish;
    end

endmodule