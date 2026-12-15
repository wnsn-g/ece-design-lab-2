module piezo_counter (
    input        clk,      
    input  [7:0] key,      
    output       piezo
);
    reg        buff;
    integer    cnt_sound;
    reg [10:0] limit;
 
    always @(*) begin
        if      (key[0]) limit = 11'd1910;   
        else if (key[1]) limit = 11'd1702;   
        else if (key[2]) limit = 11'd1516; 
        else if (key[3]) limit = 11'd1431;   
        else if (key[4]) limit = 11'd1275;   
        else if (key[5]) limit = 11'd1135;   
        else if (key[6]) limit = 11'd1011;   
        else if (key[7]) limit = 11'd955;    
        else             limit = 11'd0;
    end
 
    always @(posedge clk) begin
        if (limit == 0) begin
            cnt_sound <= 0;
            buff      <= 1'b0;
        end
        else if (cnt_sound >= limit) begin
            cnt_sound <= 0;
            buff      <= ~buff;
        end
        else
            cnt_sound <= cnt_sound + 1;
    end
 
    assign piezo = buff;
endmodule
