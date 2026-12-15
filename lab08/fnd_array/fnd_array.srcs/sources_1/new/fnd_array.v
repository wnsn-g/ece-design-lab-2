module fnd_array (
    input clk_1k,
    output reg [7:0] seg_com,
    output reg [7:0] seg_data
);
    reg       sign     = 1'b1;   
    reg [3:0] hundreds = 4'd1;   
    reg [3:0] tens     = 4'd3;   
    reg [3:0] ones     = 4'd7;  
 
    reg  [1:0] cnt_scan = 2'd0;
    reg  [3:0] cur_bcd;
    wire [7:0] dec_out;
 
    fnd_decoder U0 (.bcd(cur_bcd), .out(dec_out));
 
    always @(posedge clk_1k)
        cnt_scan <= cnt_scan + 1;
 
    always @(*) begin
        case (cnt_scan)
            2'd0 : begin                      
                seg_com  = 8'b1111_1110;
                cur_bcd  = ones;
                seg_data = dec_out;
            end
            2'd1 : begin                      
                seg_com  = 8'b1111_1101;
                cur_bcd  = tens;
                seg_data = (hundreds == 0 && tens == 0) ? 8'h00 : dec_out;
            end
            2'd2 : begin                      
                seg_com  = 8'b1111_1011;
                cur_bcd  = hundreds;
                seg_data = (hundreds == 0) ? 8'h00 : dec_out;
            end
            default : begin                   
                seg_com  = 8'b1111_0111;
                cur_bcd  = 4'd0;
                seg_data = sign ? 8'b0000_0010 : 8'h00;
            end
        endcase
    end
endmodule
