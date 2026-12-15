module half_adder (A, B, S, C);
    input  A, B;
    output S, C;
    reg    S, C;
 
    always @(*) begin
        if (A == B)
            S = 1'b0;
        else
            S = 1'b1;
 
        if (A == 1'b1 && B == 1'b1)
            C = 1'b1;
        else
            C = 1'b0;
    end
endmodule

