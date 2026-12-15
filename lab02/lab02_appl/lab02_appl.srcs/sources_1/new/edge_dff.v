module edge_dff(
    input  d, clk, clear,
    output q, qbar);

    wire g1, g2, g3, g4;

    assign g1 = ~(g2 & g4);
    assign g2 = ~(~clear & g1 & ~clk);
    assign g3 = ~(~clk & g2 & g4);
    assign g4 = ~(d & ~clear & g3);

    assign q    = ~(g2 & qbar);
    assign qbar = ~(~clear & g3 & q);

endmodule  