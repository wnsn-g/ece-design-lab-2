`timescale 1ns / 1ps
 
module tb_fnd_decoder ();
    reg  [3:0] bcd;
    wire [7:0] out;
    integer i;
 
    fnd_decoder U0 (.bcd(bcd), .out(out));
 
    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            bcd = i;
            #100;
        end
    end
endmodule

