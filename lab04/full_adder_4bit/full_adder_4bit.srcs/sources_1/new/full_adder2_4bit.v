module full_adder2_4bit (A, B, Cin, S, Cout);
    input  [3:0] A, B;
    input        Cin;
    output [3:0] S;
    output       Cout;
    wire         C0, C1, C2;
 
    full_adder FA0 (A[0], B[0], Cin, S[0], C0);
    full_adder FA1 (A[1], B[1], C0,  S[1], C1);
    full_adder FA2 (A[2], B[2], C1,  S[2], C2);
    full_adder FA3 (A[3], B[3], C2,  S[3], Cout);
endmodule

