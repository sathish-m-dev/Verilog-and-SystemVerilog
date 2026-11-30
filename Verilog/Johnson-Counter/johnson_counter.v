module dff (
    input d, clk, clr,
    output reg q,
    output qn
);

    initial begin
        q <= 1'b0;
    end
    always @(negedge clk) begin
        if (clr == 1'b0)
            q <= 1'b0;
        else
            q <= d;
    end
    assign qn = ~q;
endmodule

module johnson_counter (
    input clk, clr,
    output [3:0] q,
    output [3:0] qn
);

    dff m0(qn[3], clk, clr, q[0], qn[0]);
    dff m1(q[0],  clk, clr, q[1], qn[1]);
    dff m2(q[1],  clk, clr, q[2], qn[2]);
    dff m3(q[2],  clk, clr, q[3], qn[3]);

endmodule
