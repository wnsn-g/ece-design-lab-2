module comparator (A, B, AGB, EQ, ALB);
    input  signed [3:0] A, B;
    output AGB, EQ, ALB;
    reg    AGB, EQ, ALB;

    always @(*) begin
        if (A > B) begin
            AGB = 1'b1; EQ = 1'b0; ALB = 1'b0;
        end
        else if (A == B) begin
            AGB = 1'b0; EQ = 1'b1; ALB = 1'b0;
        end
        else begin
            AGB = 1'b0; EQ = 1'b0; ALB = 1'b1;
        end
    end
endmodule