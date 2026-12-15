module inlab2(
    input  [3:0] A, B,
    output [3:0] Y
    );
    
    assign Y = A ^ B;
    
endmodule