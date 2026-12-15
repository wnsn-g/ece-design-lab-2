module p_transfer4 (
    input  [3:0] Din,
    input        clk,
    output reg [3:0] A, B
);
    always @(posedge clk) begin
    A <= Din;
    B <= A;
end
endmodule

