`timescale 1ns / 1ps
 
module tb_abaa ();
    reg  clk, rst, sw_a, sw_b;
    wire out;
    wire [4:0] state_out;
 
    abaa U0 (.clk(clk), .rst(rst), .sw_a(sw_a), .sw_b(sw_b),
                      .out(out), .state_out(state_out));
 
    always #50 clk = ~clk;
 
    task press_a; begin sw_a = 1; #325; sw_a = 0; #275; end endtask
    task press_b; begin sw_b = 1; #325; sw_b = 0; #275; end endtask
 
    initial begin
        clk = 0; rst = 0; sw_a = 0; sw_b = 0;
        #10  rst = 1;
        #20  rst = 0;
        #95;
        press_a; press_b; press_a; press_a;    // 1 ~ 4   : abaa
        press_b; press_a; press_a;             // 5 ~ 7   : (a)baa
        press_a; press_b; press_a; press_a;    // 8 ~ 11  : abaa
        press_b; press_b; press_a; press_b;    // 12 ~ 15 : bbab
        press_a; press_a;                      // 16 ~ 17 : (ab)aa
        #300 $finish;
    end
endmodule
