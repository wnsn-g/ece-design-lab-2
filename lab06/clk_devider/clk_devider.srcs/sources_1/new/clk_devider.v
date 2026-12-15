module clk_divider (
    input  clk, reset,
    output clk1, clk2, clk4, clk8
);
    reg [2:0] cnt;
 
    always @(posedge clk or posedge reset) begin
        if (reset) cnt <= 3'b000;
        else       cnt <= cnt + 1;
    end
 
    assign clk1 = clk;       // 1 Hz
    assign clk2 = cnt[0];    // 1/2 Hz
    assign clk4 = cnt[1];    // 1/4 Hz
    assign clk8 = cnt[2];    // 1/8 Hz
endmodule
