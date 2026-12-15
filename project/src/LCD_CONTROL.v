module LCD_CONTROL (
    input        i_Rst,
    input        i_Clock,      // 50MHz
    input  [7:0] in_data,
    input        flag,
    output       lcd_rs,
    output       lcd_rw,
    output       lcd_e,
    output [7:0] lcd_data
    );

    parameter CLK_DIV = 50000;   // 50MHz / 50,000 / 2 = 500Hz

    // state
    localparam S_FUNC_SET   = 3'd0;
    localparam S_ENTRY_MODE = 3'd1;
    localparam S_DISP_ONOFF = 3'd2;
    localparam S_CLEAR_DISP = 3'd3;
    localparam S_CHECK      = 3'd4;
    localparam S_WRITE      = 3'd5;

    reg [15:0] r_Div_Cnt = 16'd0;
    reg        r_Clk_LCD = 1'b0;

    wire w_Tick = (r_Div_Cnt == CLK_DIV-1) && (r_Clk_LCD == 1'b0);

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_Div_Cnt <= 16'd0;
            r_Clk_LCD <= 1'b0;
        end
        else if (r_Div_Cnt == CLK_DIV-1)
        begin
            r_Div_Cnt <= 16'd0;
            r_Clk_LCD <= ~r_Clk_LCD;
        end
        else
            r_Div_Cnt <= r_Div_Cnt + 1'b1;
    end

    assign lcd_e = r_Clk_LCD;

    reg  [7:0] r_Buf  = 8'h00;
    reg        r_Full = 1'b0;
    reg  [2:0] r_State = S_FUNC_SET;

    wire w_Read = w_Tick && (r_State == S_CHECK) && r_Full;

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_Buf  <= 8'h00;
            r_Full <= 1'b0;
        end
        else if (flag)
        begin
            r_Buf  <= in_data;
            r_Full <= 1'b1;
        end
        else if (w_Read)
            r_Full <= 1'b0;
    end

    // ---------------- LCD state machine ----------------
    reg       r_RS   = 1'b0;
    reg       r_RW   = 1'b1;
    reg [7:0] r_DATA = 8'h00;

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_State <= S_FUNC_SET;
            r_RS    <= 1'b0;
            r_RW    <= 1'b1;
            r_DATA  <= 8'h00;
        end
        else if (w_Tick)
        begin
            case (r_State)
            S_FUNC_SET :   // DL=1(8bit), N=1(2line), F=0(5x8)
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h38};
                    r_State <= S_ENTRY_MODE;
                end
            S_ENTRY_MODE :
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h06};
                    r_State <= S_DISP_ONOFF;
                end
            S_DISP_ONOFF :
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h0E};
                    r_State <= S_CLEAR_DISP;
                end
            S_CLEAR_DISP : // Clear display
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h01};
                    r_State <= S_CHECK;
                end
            S_CHECK :
                begin
                    if (r_Full)
                    begin
                        {r_RS, r_RW, r_DATA} <= {2'b10, r_Buf};  // RS=1: data write
                        r_State <= S_WRITE;
                    end
                    else
                        {r_RS, r_RW, r_DATA} <= {2'b01, 8'h00};  // do nothing
                end
            S_WRITE :
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b01, 8'h00};
                    r_State <= S_CHECK;
                end
            default :
                r_State <= S_FUNC_SET;
            endcase
        end
    end

    assign lcd_rs   = r_RS;
    assign lcd_rw   = r_RW;
    assign lcd_data = r_DATA;

endmodule
