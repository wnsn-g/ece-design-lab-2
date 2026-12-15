
module EV_UART_TX (
    input        i_Rst,          // Button SW# (active high)
    input        i_Clock,        // 50MHz main clock
    input  [8:0] i_Button,       // [8]=SW1 ... [0]=SW9
    output       o_TX_Serial     // USB TXD (F6)
    );

    reg  [8:0] r_Btn_1, r_Btn_2; 
    reg        r_Pressed_d; 
    reg        r_TX_DV; 
    reg  [7:0] r_TX_Byte; 
    reg  [7:0] w_ASCII;

    wire w_Pressed = |r_Btn_2; 

   
    always @(*)
    begin
        case (r_Btn_2)
            9'b100000000 : w_ASCII = 8'h31;
            9'b010000000 : w_ASCII = 8'h32;
            9'b001000000 : w_ASCII = 8'h33;
            9'b000100000 : w_ASCII = 8'h34;
            9'b000010000 : w_ASCII = 8'h35;
            9'b000001000 : w_ASCII = 8'h36;
            9'b000000100 : w_ASCII = 8'h37;
            9'b000000010 : w_ASCII = 8'h38;
            9'b000000001 : w_ASCII = 8'h39;
            default      : w_ASCII = 8'h00;
        endcase
    end

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_Btn_1     <= 9'b0;
            r_Btn_2     <= 9'b0;
            r_Pressed_d <= 1'b0;
            r_TX_DV     <= 1'b0;
            r_TX_Byte   <= 8'h00;
        end
        else
        begin
            r_Btn_1     <= i_Button;
            r_Btn_2     <= r_Btn_1;
            r_Pressed_d <= w_Pressed;

            r_TX_DV <= w_Pressed & ~r_Pressed_d;

            if (w_Pressed & ~r_Pressed_d)
                r_TX_Byte <= w_ASCII;
        end
    end

    UART_TX U0 (
        .i_Rst(i_Rst),
        .i_Clock(i_Clock),
        .i_TX_DV(r_TX_DV),
        .i_TX_Byte(r_TX_Byte),
        .o_TX_Active( ),
        .o_TX_Serial(o_TX_Serial),
        .o_TX_Done( )
        );

endmodule
