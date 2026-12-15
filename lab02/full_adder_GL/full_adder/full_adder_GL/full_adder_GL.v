
module full_adder_GL(
    input A, B, Cin,
    output S, Cout
    );
    
    wire S1, C1, C2;
    
    xor U0(S1, A, B);
    and U1(C1, A, B);
    xor U2(S, S1, Cin);
    and U3(C2, Cin, S1);
    or U4(Cout, C1, C2);
    
endmodule
