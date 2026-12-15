module sipo4 (
    input reset, clk, Din,
    output reg [3:0] Q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            Q <= 4'b0000;
        else
            Q <= {Din, Q[3:1]};
    end
endmodule
