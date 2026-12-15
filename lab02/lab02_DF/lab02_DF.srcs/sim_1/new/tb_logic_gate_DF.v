`timescale 1ns / 1ps

module tb_logic_gate_DF();

wire X, Y, Z;
reg A, B;

logic_gate_DF DUT (A, B, X, Y, Z);

initial begin
    A = 0; B = 0;
    #100 A = 1;
    #100 A = 0; B = 1;
    #100 A = 1;
    
end
endmodule
