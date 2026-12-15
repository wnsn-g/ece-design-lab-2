module full_adder (A, B, Cin, S, Cout);
    input  A, B, Cin;
    output S, Cout;
    wire   S1, C1, C2;
 
    half_adder HA0 (.A(A),  .B(B),   .S(S1), .C(C1));
    half_adder HA1 (.A(S1), .B(Cin), .S(S),  .C(C2));
 
    assign Cout = C1 | C2;
endmodule
