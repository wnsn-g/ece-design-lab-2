`timescale 1ns / 1ps

module tb_updown_fnd ();
    reg  clk_1k, reset, sw_up, sw_down, sw_load;
    reg  [7:0] load_data;
    wire [7:0] seg_com, seg_data;

    updown_fnd U0 (.clk_1k(clk_1k), .reset(reset), .sw_up(sw_up),
                   .sw_down(sw_down), .sw_load(sw_load),
                   .load_data(load_data),
                   .seg_com(seg_com), .seg_data(seg_data));

    always #5 clk_1k = ~clk_1k;     // 시뮬레이션용, tick = 10us

    task touch_up;   begin sw_up   = 1; #30; sw_up   = 0; #20; end endtask
    task touch_down; begin sw_down = 1; #30; sw_down = 0; #20; end endtask
    task touch_load; begin sw_load = 1; #30; sw_load = 0; #20; end endtask

    initial begin
        clk_1k = 0; reset = 0; sw_up = 0; sw_down = 0; sw_load = 0;
        load_data = 8'd125;
        #1  reset = 1;
        #20 reset = 0;
        #30000;          // tick 3번 up : 0 -> 3
        touch_down;
        #50000;          // tick 5번 down : 3 -> -2
        touch_load;      // 125 load
        touch_up;
        #40000;          // 125 -> 127 -> -128 -> -127
        $finish;
    end
endmodule