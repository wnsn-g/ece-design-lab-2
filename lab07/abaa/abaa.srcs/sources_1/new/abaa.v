module abaa (
    input  clk, rst, sw_a, sw_b,
    output reg out,
    output reg [4:0] state_out
);
    wire a, b;
 
    in_sync U_A (.clk(clk), .in_sw(sw_a), .in_sync(a));
    in_sync U_B (.clk(clk), .in_sw(sw_b), .in_sync(b));
 
    localparam S0 = 3'd0, S1 = 3'd1, S2 = 3'd2,
               S3 = 3'd3, S4 = 3'd4;
    reg [2:0] state, next_state;
 
    // 상태 천이 순차회로
    always @(posedge clk or posedge rst) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end
 
    // Next state 조합회로
    always @(*) begin
        next_state = state;
        case (state)
            S0 : if (a) next_state = S1;
                 else if (b) next_state = S0;
            S1 : if (a) next_state = S1;
                 else if (b) next_state = S2;
            S2 : if (a) next_state = S3;
                 else if (b) next_state = S0;
            S3 : if (a) next_state = S4;
                 else if (b) next_state = S2;
            S4 : if (a) next_state = S1;
                 else if (b) next_state = S2;
            default : next_state = S0;
        endcase
    end
 
    // Output 조합회로
    always @(*) begin
        out = (state == S4);
        state_out = 5'b00001 << state;
    end
endmodule

