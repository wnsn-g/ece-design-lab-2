`timescale 1ns / 1ps

module tb_app1 ();
    reg  a, b, c, d;
    wire f;

    app1 U0 (.a(a), .b(b), .c(c), .d(d), .f(f));

    integer i;
    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {a, b, c, d} = i;
            #100;
        end
    end
endmodule