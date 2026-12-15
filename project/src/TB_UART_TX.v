//////////////////////////////////////////////////////////////////////
//  - Clock 50MHz, Baud rate 9600
//  - simulation runtime 1.2ms
//////////////////////////////////////////////////////////////////////
`timescale 1ns/10ps

module TB_UART_TX ( );

  parameter c_CLOCK_PERIOD_NS = 20;      // 50MHz
  parameter c_CLKS_PER_BIT    = 5208;    // 50,000,000 / 9600
  parameter c_BIT_PERIOD      = 104167;  // 1/9600 s (ns)

  reg r_Rst   = 0;
  reg r_Clock = 0;
  reg r_TX_DV = 0;
  reg [7:0] r_TX_Byte = 0;
  wire w_TX_Active;
  wire w_TX_Serial;

  UART_TX #(.CLKS_PER_BIT(c_CLKS_PER_BIT)) UART_TX_Inst
    (.i_Rst(r_Rst),
     .i_Clock(r_Clock),
     .i_TX_DV(r_TX_DV),
     .i_TX_Byte(r_TX_Byte),
     .o_TX_Active(w_TX_Active),
     .o_TX_Serial(w_TX_Serial),
     .o_TX_Done()
     );

  always
    #(c_CLOCK_PERIOD_NS/2) r_Clock <= !r_Clock;

  // Main Testing:
  initial
    begin
      // Tell UART to send a command (exercise TX) at 50us
      #50000;
      @(posedge r_Clock);
      r_TX_DV   <= 1'b1;
      r_TX_Byte <= 8'h53;
      @(posedge r_Clock);
      r_TX_DV   <= 1'b0;
    end

endmodule
