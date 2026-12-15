//////////////////////////////////////////////////////////////////////
//  - time unit 1ns, main clock 50MHz
//  - simulation runtime 4ms
//////////////////////////////////////////////////////////////////////
`timescale 1ns/1ps

module TB_EV_UART_TX ( );

    reg        i_Rst    = 1'b0;
    reg        i_Clock  = 1'b0;
    reg  [8:0] i_Button = 9'b000000000;
    wire       o_TX_Serial;

    EV_UART_TX DUT (
        .i_Rst(i_Rst),
        .i_Clock(i_Clock),
        .i_Button(i_Button),
        .o_TX_Serial(o_TX_Serial)
        );

    // 50MHz clock generator
    always #10 i_Clock = ~i_Clock;

    initial begin
        #425000
        i_Button = 9'b000010000;   // Button SW5
        #3200000
        i_Button = 9'b000000000;
    end

endmodule
