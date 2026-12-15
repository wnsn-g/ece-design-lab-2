module up_down_counter (
    input        clk, reset, mode, load,
    input  [3:0] data,
    output reg [3:0] cnt
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            cnt <= 4'b0000;
        else if (load)
            cnt <= data;
        else if (mode)
            cnt <= cnt + 1;
        else
            cnt <= cnt - 1;
    end
endmodule
