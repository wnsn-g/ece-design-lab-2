module mux (A, B, S, Q);
    input  [1:0] A, B;
    input        S;
    output [1:0] Q;
    reg    [1:0] Q;
 
    always @(*) begin
        case (S)
            1'b0    : Q = A;
            1'b1    : Q = B;
            default : Q = 2'b00;
        endcase
    end
endmodule
