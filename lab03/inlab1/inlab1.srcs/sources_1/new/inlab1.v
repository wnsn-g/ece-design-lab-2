module inlab1(
    input A, B,
    output reg X, Y, Z
    );
    
    always @(*) begin
        if (A == 1 && B == 1)
            X = 1'b1;
        else X = 1'b0;
    end
            
    always @(*) begin
        if (A == 1 || B == 1)   
            Y = 1'b1;
        else Y = 1'b0;
    end
    always @(*) begin
        if (A == B)
            Z = 1'b0;
        else Z = 1'b1;
    end
    
 endmodule            
                
            