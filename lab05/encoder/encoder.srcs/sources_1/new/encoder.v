module encoder (A, Y);
    input  [3:0] A;
    output [1:0] Y;
 
    assign Y = (A == 4'b0001) ? 2'b00 :
               (A == 4'b0010) ? 2'b01 :
               (A == 4'b0100) ? 2'b10 :
               (A == 4'b1000) ? 2'b11 : 2'b00;
endmodule

