`timescale 1ns/1ps

module tb_inlab4;

    reg  A, B, Cin;
    wire S, Cout;
    integer k;

    inlab4 U0 ( A, B, Cin, S, Cout );

    initial begin
        forever begin
            for (k = 0; k < 8; k = k + 1) begin
                Cin = k / 4;
                B   = (k % 4) / 2;
                A   = k % 2;
                #10;
            end
        end
    end

    initial #200 $finish;

endmodule