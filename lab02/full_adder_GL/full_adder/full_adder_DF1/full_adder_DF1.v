module full_adder_DF1 (
    input A, B, Cin,
    output S, Cout );
    assign S = A ^ B ^ Cin;
    assign Cout = (A & B) | (Cin & (A ^ B));
endmodule
