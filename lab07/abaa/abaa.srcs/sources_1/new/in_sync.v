module in_sync (
    input  clk, in_sw,
    output reg in_sync
);
    reg sw_d;
 
    always @(negedge clk) begin
        in_sync <= in_sw & ~sw_d;
        sw_d    <= in_sw;
    end
endmodule
