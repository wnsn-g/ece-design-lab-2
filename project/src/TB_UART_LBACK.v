//////////////////////////////////////////////////////////////////////
//  - time unit 1ns, main clock 50MHz, baud rate 9600
//  - simulation runtime 2.5ms
//////////////////////////////////////////////////////////////////////
`timescale 1ns/10ps

module TB_UART_LBACK ( );

    parameter c_CLOCK_PERIOD_NS = 20;      // 50MHz
    parameter c_BIT_PERIOD      = 104167;  // 1/9600 s (ns)

    reg        r_Rst       = 1'b0;
    reg        i_Clock     = 1'b0;
    reg        r_RX_Serial = 1'b1;   // idle = high
    wire [7:0] o_RX_Byte;
    wire       o_TX_Serial;

    task UART_WRITE_BYTE;
        input [7:0] i_Data;
        integer     ii;
        begin
            // Send Start Bit
            r_RX_Serial <= 1'b0;
            #(c_BIT_PERIOD);
            #1000;

            // Send Data Byte (LSB first)
            for (ii=0; ii<8; ii=ii+1)
            begin
                r_RX_Serial <= i_Data[ii];
                #(c_BIT_PERIOD);
            end

            // Send Stop Bit
            r_RX_Serial <= 1'b1;
            #(c_BIT_PERIOD);
        end
    endtask

    UART_LBACK DUT (
        .i_Rst(r_Rst),
        .i_Clock(i_Clock),
        .i_RX_Serial(r_RX_Serial),
        .o_RX_Byte(o_RX_Byte),
        .o_TX_Serial(o_TX_Serial)
        );

    always
        #(c_CLOCK_PERIOD_NS/2) i_Clock <= !i_Clock;

    initial begin
        #333333
        UART_WRITE_BYTE(8'h35);
    end

endmodule
