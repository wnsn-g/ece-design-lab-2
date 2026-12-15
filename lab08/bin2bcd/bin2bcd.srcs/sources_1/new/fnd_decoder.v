module fnd_decoder (
    input  [3:0] bcd,
    output reg [7:0] out     // {a, b, c, d, e, f, g, dp}
);
    always @(*) begin
        case (bcd)
            4'd0    : out = 8'b1111_1100;
            4'd1    : out = 8'b0110_0000;
            4'd2    : out = 8'b1101_1010;
            4'd3    : out = 8'b1111_0010;
            4'd4    : out = 8'b0110_0110;
            4'd5    : out = 8'b1011_0110;
            4'd6    : out = 8'b1011_1110;
            4'd7    : out = 8'b1110_0000;
            4'd8    : out = 8'b1111_1110;
            4'd9    : out = 8'b1111_0110;
            default : out = 8'b0000_0000;
        endcase
    end
endmodule
