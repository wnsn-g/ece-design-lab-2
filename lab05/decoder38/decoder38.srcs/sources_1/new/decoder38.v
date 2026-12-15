module decoder38 (C, B, A, O);
    input        C, B, A;
    output [7:0] O;
    reg    [7:0] O;
 
    always @(*) begin
        if      ({C, B, A} == 3'b000) O = 8'b00000001;
        else if ({C, B, A} == 3'b001) O = 8'b00000010;
        else if ({C, B, A} == 3'b010) O = 8'b00000100;
        else if ({C, B, A} == 3'b011) O = 8'b00001000;
        else if ({C, B, A} == 3'b100) O = 8'b00010000;
        else if ({C, B, A} == 3'b101) O = 8'b00100000;
        else if ({C, B, A} == 3'b110) O = 8'b01000000;
        else                          O = 8'b10000000;
    end
endmodule
