module lcd_blink(
    input clk,    // main clock 10kHz
    input rst,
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
              blinking     = 4'b1000;

    reg [3:0] state     = power_on;
    integer   cnt       = 0;
    integer   cnt_500hz = 0;
    reg       clk_500hz = 1'b0;
    reg [9:0] DATA      = 10'b0;
    reg       disp_on   = 1'b1;    // 현재 화면 on/off 상태

    assign {lcd_rs, lcd_rw, lcd_data} = DATA;
    assign lcd_e = clk_500hz;

    always @(posedge clk) begin
        if (cnt_500hz >= 9) begin
            cnt_500hz <= 0;
            clk_500hz <= ~clk_500hz;
        end
        else cnt_500hz <= cnt_500hz + 1;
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
                    if (cnt >= 250) begin cnt <= 0; state <= blinking; end  // 0.5초
                    else cnt <= cnt + 1;
                blinking : begin
                    disp_on <= ~disp_on;
                    state   <= hold;
                end
                default : state <= clear_disp;
            endcase
        end
    end

    always @(posedge clk_500hz) begin
        case (state)
            function_set : DATA <= {2'b00, 8'b00111000};
            entry_mode   : DATA <= {2'b00, 8'b00000110};
            init_disp_on : DATA <= {2'b00, 8'b00001100};   // 커서 없이 화면 on
            clear_disp   : DATA <= {2'b00, 8'b00000001};
            line1 :
                case (cnt)
                    0  : DATA <= {2'b00, 8'b10000000}; // cursor first line
                    1  : DATA <= {2'b10, 8'h32};  // '2'
                    2  : DATA <= {2'b10, 8'h30};  // '0'
                    3  : DATA <= {2'b10, 8'h32};  // '2'
                    4  : DATA <= {2'b10, 8'h33};  // '3'
                    5  : DATA <= {2'b10, 8'h34};  // '4'
                    6  : DATA <= {2'b10, 8'h34};  // '4'
                    7  : DATA <= {2'b10, 8'h30};  // '0'
                    8  : DATA <= {2'b10, 8'h30};  // '0'
                    9  : DATA <= {2'b10, 8'h34};  // '4'
                    10 : DATA <= {2'b10, 8'h32};  // '2'
                    default : DATA <= {2'b01, 8'b00000000};
                endcase
            line2 :
                case (cnt)
                    0  : DATA <= {2'b00, 8'b11000000}; // cursor second line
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
            hold     : DATA <= {2'b01, 8'b00000000};
            blinking : DATA <= disp_on ? {2'b00, 8'b00001000}    // display off
                                       : {2'b00, 8'b00001100};   // display on
            default  : DATA <= {2'b01, 8'b00000000};
        endcase
    end
endmodule