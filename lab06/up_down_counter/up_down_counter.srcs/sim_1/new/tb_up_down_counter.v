`timescale 1ns / 1ps
 
module tb_up_down_counter ();
    reg        clk, reset, mode, load;
    reg  [3:0] data;
    wire [3:0] cnt;
 
    up_down_counter U0 (.clk(clk), .reset(reset), .mode(mode),
                        .load(load), .data(data), .cnt(cnt));
 
    always #50 clk = ~clk;
 
    initial begin
        clk = 0; reset = 0; mode = 1; load = 0; data = 4'b1010;
        #10  reset = 1;
        #20  reset = 0;             // 0000부터 up counting
        #470 load = 1;              // 500ns : 다음 edge에서 1010 load
        #100 load = 0; mode = 0;    // 600ns : down counting
        #1300 reset = 1;            // 1900ns : 비동기 reset
        #20  reset = 0;
    end
endmodule
