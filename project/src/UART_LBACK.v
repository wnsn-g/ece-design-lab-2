module UART_LBACK (
    input        i_Rst,          // Button SW# (active high)
    input        i_Clock,        // 50MHz main clock
    input        i_RX_Serial,    // USB RXD (C6)
    output [7:0] o_RX_Byte,      // [7]=LED1(MSB) ... [0]=LED8(LSB)
    output       o_TX_Serial     // USB TXD (F6)
    );

    wire w_RX_DV;

    UART_RX U_RX (
        .i_Rst(i_Rst),
        .i_Clock(i_Clock),
        .i_RX_Serial(i_RX_Serial),
        .o_RX_DV(w_RX_DV),
        .o_RX_Byte(o_RX_Byte)
        );

    UART_TX U_TX (
        .i_Rst(i_Rst),
        .i_Clock(i_Clock),
        .i_TX_DV(w_RX_DV),
        .i_TX_Byte(o_RX_Byte),
        .o_TX_Active( ),
        .o_TX_Serial(o_TX_Serial),
        .o_TX_Done( )
        );

endmodule
