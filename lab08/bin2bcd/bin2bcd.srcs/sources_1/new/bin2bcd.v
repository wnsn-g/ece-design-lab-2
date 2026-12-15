module bin2bcd (
    input        clk_1k,
    input  [7:0] binary,
    output [7:0] seg_com,
    output [7:0] seg_data
);
    reg [7:0] mag;
    reg [3:0] h, t, o;
    integer   i;
 
    always @(*) begin
        mag = binary[7] ? (~binary + 8'd1) : binary; 
        h = 4'd0; t = 4'd0; o = 4'd0;
        for (i = 7; i >= 0; i = i - 1) begin        
            if (h >= 5) h = h + 4'd3;
            if (t >= 5) t = t + 4'd3;
            if (o >= 5) o = o + 4'd3;
            h = {h[2:0], t[3]};
            t = {t[2:0], o[3]};
            o = {o[2:0], mag[i]};
        end
    end
 
    fnd_array U0 (.clk_1k(clk_1k), .sign(binary[7]),
                  .hundreds(h), .tens(t), .ones(o),
                  .seg_com(seg_com), .seg_data(seg_data));
endmodule

