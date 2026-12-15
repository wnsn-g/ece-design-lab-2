module fulladder1 (
    input  [1:0] A, B,
    input        Cin,
    output reg [1:0] S,
    output reg   Cout
);
    reg c0;  

    always @(*) begin
        S[0] = A[0] ^ B[0] ^ Cin;
        c0   = (A[0] & B[0]) | (Cin & (A[0] ^ B[0]));

        S[1] = A[1] ^ B[1] ^ c0;
        Cout = (A[1] & B[1]) | (c0 & (A[1] ^ B[1]));
    end
endmodule