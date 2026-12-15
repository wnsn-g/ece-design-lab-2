module inlab3(
    input  [3:0] A, B,
    output reg [3:0] Y
    );
    
    always @(*) begin
        if (A == B)
            Y = 4'b0000;
        else
            Y = A ^ B;
    end
    
endmodule