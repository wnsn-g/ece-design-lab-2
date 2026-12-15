module app1 (a, b, c, d, f);
    input  a, b, c, d;
    output f;
    reg    f;

    always @(*) begin
        case ({a, b, c, d})
          
            4'b0010 : f = 1'b1;
            4'b0101 : f = 1'b1;
            4'b0111 : f = 1'b1;
            4'b1101 : f = 1'b1;
            4'b1110 : f = 1'b1;
            4'b1111 : f = 1'b1;
            default : f = 1'b0;
        endcase
    end
endmodule