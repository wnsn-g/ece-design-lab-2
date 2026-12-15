module full_adder_DF2 (
    input A, B, Cin,
    output S, Cout );

    wire S1, C1, C2;

    assign S1 = A ^ B;
    assign C1 = A & B;
    assign S = S1 ^ Cin;
    assign C2 = Cin & S1;
    assign Cout = C1 | C2;
endmodule