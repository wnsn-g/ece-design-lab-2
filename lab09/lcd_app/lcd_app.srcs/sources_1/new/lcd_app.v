
module lcd_app(
    input clk,    // main clock 10kHz
    input rst,
    input sw1, sw2, sw3, sw4,   // Button SW1 ~ SW4
    output lcd_rs, lcd_rw, lcd_e,
    output [7:0] lcd_data
    );
    parameter power_on     = 4'b0000,
              function_set = 4'b0001,
              entry_mode   = 4'b0010,
              init_disp_on = 4'b0011,
              clear_disp   = 4'b0100,
              line1        = 4'b0101,
              line2        = 4'b0110,
              hold         = 4'b0111,
              blinking     = 4'b1000,
              shift_r      = 4'b1001,
              shift_l      = 4'b1010,
              disp_restore = 4'b1011;

    reg [3:0] state     = power_on;
    integer   cnt       = 0;
    integer   cnt_500hz = 0;
    reg       clk_500hz = 1'b0;
    reg [9:0] DATA      = 10'b0;
    reg       disp_on   = 1'b1;
    reg [1:0] mode      = 2'd0;    // 0 stop, 1 blink, 2 right, 3 left
    reg [3:0] sw_d      = 4'b0;
    wire [3:0] touch = {sw4, sw3, sw2, sw1} & ~sw_d;

    assign {lcd_rs, lcd_rw, lcd_data} = DATA;
    assign lcd_e = clk_500hz;

    always @(posedge clk) begin
        if (cnt_500hz >= 9) begin
            cnt_500hz <= 0;
            clk_500hz <= ~clk_500hz;
        end
        else cnt_500hz <= cnt_500hz + 1;
    end

    // mode 선택 (터치 한 번에 한 번만 바뀜)
    always @(posedge clk_500hz or posedge rst) begin
        if (rst) begin
            mode <= 2'd0;
            sw_d <= 4'b0;
        end
        else begin
            sw_d <= {sw4, sw3, sw2, sw1};       // 이전 버튼 값 저장
            if      (touch[0]) mode <= 2'd0;   // SW1 : stop
            else if (touch[1]) mode <= 2'd1;   // SW2 : blink
            else if (touch[2]) mode <= 2'd2;   // SW3 : shift right
            else if (touch[3]) mode <= 2'd3;   // SW4 : shift left
        end
    end

    always @(posedge clk_500hz or posedge rst) begin
        if (rst) begin
            state   <= function_set;
            disp_on <= 1'b1;
        end
        else begin
            case (state)
                power_on     : state <= function_set;
                function_set : state <= entry_mode;
                entry_mode   : state <= init_disp_on;
                init_disp_on : state <= clear_disp;
                clear_disp   : begin cnt <= 0; state <= line1; end
                line1 :
                    if (cnt >= 20) begin cnt <= 0; state <= line2; end
                    else cnt <= cnt + 1;
                line2 :
                    if (cnt >= 20) begin cnt <= 0; state <= hold; end
                    else cnt <= cnt + 1;
                hold :
                    if (mode != 2'd1 && !disp_on) begin   
                        cnt   <= 0;
                        state <= disp_restore;
                    end
                    else if (cnt >= 250) begin           // 0.5초
                        cnt <= 0;
                        case (mode)
                            2'd1 : state <= blinking;
                            2'd2 : state <= shift_r;
                            2'd3 : state <= shift_l;
                            default : state <= hold;
                        endcase
                    end
                    else cnt <= cnt + 1;
                blinking     : begin disp_on <= ~disp_on; state <= hold; end
                disp_restore : begin disp_on <= 1'b1;     state <= hold; end
                shift_r      : state <= hold;
                shift_l      : state <= hold;
                default      : state <= clear_disp;
            endcase
        end
    end

    always @(posedge clk_500hz) begin
        case (state)
            function_set : DATA <= {2'b00, 8'b00111000};
            entry_mode   : DATA <= {2'b00, 8'b00000110};
            init_disp_on : DATA <= {2'b00, 8'b00001100};
            clear_disp   : DATA <= {2'b00, 8'b00000001};
            line1        : // 학번 2023440042
                case (cnt)
                    0  : DATA <= {2'b00, 8'b10000000};
                    1  : DATA <= {2'b10, 8'h32};  2  : DATA <= {2'b10, 8'h30};
                    3  : DATA <= {2'b10, 8'h32};  4  : DATA <= {2'b10, 8'h33};
                    5  : DATA <= {2'b10, 8'h34};  6  : DATA <= {2'b10, 8'h34};
                    7  : DATA <= {2'b10, 8'h30};  8  : DATA <= {2'b10, 8'h30};
                    9  : DATA <= {2'b10, 8'h34};  10 : DATA <= {2'b10, 8'h32};
                    default : DATA <= {2'b01, 8'b00000000};
                endcase
            line2        : // Park Sangwon
                case (cnt)
                    0  : DATA <= {2'b00, 8'b11000000};
                    1  : DATA <= {2'b10, 8'h50};  // 'P'
                    2  : DATA <= {2'b10, 8'h61};  // 'a'
                    3  : DATA <= {2'b10, 8'h72};  // 'r'
                    4  : DATA <= {2'b10, 8'h6B};  // 'k'
                    5  : DATA <= {2'b10, 8'h20};  // ' '
                    6  : DATA <= {2'b10, 8'h53};  // 'S'
                    7  : DATA <= {2'b10, 8'h61};  // 'a'
                    8  : DATA <= {2'b10, 8'h6E};  // 'n'
                    9  : DATA <= {2'b10, 8'h67};  // 'g'
                    10 : DATA <= {2'b10, 8'h77};  // 'w'
                    11 : DATA <= {2'b10, 8'h6F};  // 'o'
                    12 : DATA <= {2'b10, 8'h6E};  // 'n'
                    default : DATA <= {2'b01, 8'b00000000};
                endcase
            hold         : DATA <= {2'b01, 8'b00000000};
            blinking     : DATA <= disp_on ? {2'b00, 8'b00001000}
                                           : {2'b00, 8'b00001100};
            disp_restore : DATA <= {2'b00, 8'b00001100};   // display on
            shift_r      : DATA <= {2'b00, 8'b00011100};   // shift right
            shift_l      : DATA <= {2'b00, 8'b00011000};   // shift left
            default      : DATA <= {2'b01, 8'b00000000};
        endcase
    end
endmodule