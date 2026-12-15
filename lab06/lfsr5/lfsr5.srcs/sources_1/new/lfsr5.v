module lfsr5 (
    input clk, reset,
    output reg [0:4] Q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            Q <= 5'b10111;
        else begin
            Q[0] <= Q[1] ^ Q[4];
            Q[1] <= Q[0];
            Q[2] <= Q[1];
            Q[3] <= Q[2];
            Q[4] <= Q[3];
        end
    end
endmodule
