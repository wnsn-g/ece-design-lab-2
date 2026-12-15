//////////////////////////////////////////////////////////////////////
//  - simulation runtime 30ms
//////////////////////////////////////////////////////////////////////
`timescale 1ns / 1ps

module TB_LCD_CONTROL( );

    reg clk = 1'b0;
    reg rst = 1'b0;
    reg [7:0] in_data = 8'h00;
    reg flag = 1'b0;
    wire lcd_rs;
    wire lcd_rw;
    wire lcd_e;
    wire [7:0] lcd_data;

    LCD_CONTROL DUT(
        .i_Rst(rst),
        .i_Clock(clk),
        .in_data(in_data),
        .flag(flag),
        .lcd_rs(lcd_rs),
        .lcd_rw(lcd_rw),
        .lcd_e(lcd_e),
        .lcd_data(lcd_data)
        );

    // 50MHz clock generator
    always #10 clk = ~clk;

    // Stimulus
    initial begin
        #12500000
        in_data = 8'h53;
        flag = 1'b1;
        #20
        flag = 1'b0;
        #9000000
        in_data = 8'h31;
        flag = 1'b1;
        #20
        flag = 1'b0;
    end

endmodule
