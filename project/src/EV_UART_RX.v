module EV_UART_RX (
    input        i_Rst,
    input        i_Clock,
    input        i_RX_Serial,
    output [7:0] o_RX_Byte
    );

    UART_RX U0 (
        .i_Rst(i_Rst),
        .i_Clock(i_Clock),
        .i_RX_Serial(i_RX_Serial),
        .o_RX_DV( ),
        .o_RX_Byte(o_RX_Byte)
        );

endmodule