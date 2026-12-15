module updown_fnd (
    input        clk_1k,
    input        reset,                
    input        sw_up, sw_down, sw_load,
    input  [7:0] load_data,           
    output [7:0] seg_com,
    output [7:0] seg_data
);
    wire up, down, load;
 
    in_sync U_UP   (.clk(clk_1k), .in_sw(sw_up),   .in_sync(up));
    in_sync U_DOWN (.clk(clk_1k), .in_sw(sw_down), .in_sync(down));
    in_sync U_LOAD (.clk(clk_1k), .in_sw(sw_load), .in_sync(load));
 
    reg              mode;          
    reg  [9:0]       cnt_1s;
    reg  signed [7:0] count;
    wire             tick = (cnt_1s == 10'd999);
 
    always @(posedge clk_1k or posedge reset) begin
        if (reset) begin
            mode   <= 1'b1;
            cnt_1s <= 10'd0;
            count  <= 8'sd0;
        end
        else begin
            if (up)   mode <= 1'b1;
            if (down) mode <= 1'b0;
 
            cnt_1s <= tick ? 10'd0 : cnt_1s + 1;
 
            if (load)      count <= load_data;
            else if (tick) count <= mode ? count + 1 : count - 1;
        end
    end
 
    bin2bcd U_FND (.clk_1k(clk_1k), .binary(count),
                   .seg_com(seg_com), .seg_data(seg_data));
endmodule
