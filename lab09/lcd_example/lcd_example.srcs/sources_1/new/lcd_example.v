// Hello, World! - shift right
module lcd_example(
    input clk,   // main clock 10kHz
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
              shift_r      = 4'b1000;

    reg  [3:0] state     = power_on;
    integer    cnt       = 0;
    integer    cnt_500hz = 0;
    reg        clk_500hz = 1'b0;
    reg  [9:0] DATA      = {2'b01, 8'b00000000};   // {RS, RW, D[7:0]}

    assign {lcd_rs, lcd_rw, lcd_data} = DATA;
    assign lcd_e = clk_500hz;

    // clock divider : 10kHz -> 500Hz (10클럭마다 토글, 주기 2ms)
    always @(posedge clk) begin
        if (cnt_500hz >= 9) begin
            cnt_500hz <= 0;
            clk_500hz <= ~clk_500hz;
        end
        else
            cnt_500hz <= cnt_500hz + 1;
    end

    // state machine
    always @(posedge clk_500hz or posedge rst) begin
        if (rst)
            state <= function_set;
        else begin
            case (state)
            power_on     : state <= function_set;
            function_set : state <= entry_mode;
            entry_mode   : state <= init_disp_on;
            init_disp_on : state <= clear_disp;
            clear_disp   : begin
                cnt   <= 0;
                state <= line1;
                end
            line1 :
                if (cnt >= 20) begin
                    cnt   <= 0;
                    state <= line2;
                end
                else cnt <= cnt + 1;
            line2 :
                if (cnt >= 20) begin
                    cnt   <= 0;
                    state <= hold;
                end
                else cnt <= cnt + 1;
            hold :
                if (cnt >= 500) begin        // 500 x 2ms = 1초
                    cnt   <= 0;
                    state <= shift_r;
                end
                else cnt <= cnt + 1;
            shift_r : state <= hold;
            default : state <= clear_disp;
            endcase
        end
    end

    // operation on each state
    always @(posedge clk_500hz) begin
        case (state)
        function_set : DATA <= {2'b00, 8'b00111000}; // 8bit, 2line, 5x8
        entry_mode   : DATA <= {2'b00, 8'b00000110}; // I/D=1, SH=0
        init_disp_on : DATA <= {2'b00, 8'b00001100}; // display on, cursor off
        clear_disp   : DATA <= {2'b00, 8'b00000001}; // clear display
        line1 :
            case (cnt)
            0 : DATA <= {2'b00, 8'b10000000}; // cursor first line
            1 : DATA <= {2'b10, 8'h20};       // write space
            2 : DATA <= {2'b10, 8'h48};       // write 'H'
            3 : DATA <= {2'b10, 8'h65};       // write 'e'
            4 : DATA <= {2'b10, 8'h6C};       // write 'l'
            5 : DATA <= {2'b10, 8'h6C};       // write 'l'
            6 : DATA <= {2'b10, 8'h6F};       // write 'o'
            7 : DATA <= {2'b10, 8'h2C};       // write ','
            default : DATA <= {2'b01, 8'b00000000}; // do nothing
            endcase
        line2 :
            case (cnt)
            0 : DATA <= {2'b00, 8'b11000000}; // cursor second line
            1 : DATA <= {2'b10, 8'h20};       // write space
            2 : DATA <= {2'b10, 8'h57};       // write 'W'
            3 : DATA <= {2'b10, 8'h6F};       // write 'o'
            4 : DATA <= {2'b10, 8'h72};       // write 'r'
            5 : DATA <= {2'b10, 8'h6C};       // write 'l'
            6 : DATA <= {2'b10, 8'h64};       // write 'd'
            7 : DATA <= {2'b10, 8'h21};       // write '!'
            default : DATA <= {2'b01, 8'b00000000}; // do nothing
            endcase
        hold    : DATA <= {2'b01, 8'b00000000}; // do nothing
        shift_r : DATA <= {2'b00, 8'b00011100}; // display shift right
        default : DATA <= {2'b01, 8'b00000000}; // do nothing
        endcase
    end
endmodule