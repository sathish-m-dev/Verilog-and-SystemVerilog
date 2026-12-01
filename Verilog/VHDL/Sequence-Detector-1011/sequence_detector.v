module dff (
    input clk, rst, en, D,
    output reg Q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            Q <= 1'b0;
        else if (en)
            Q <= D;
    end

endmodule

/**********/
module seqdet1011_fsm (
    input clk, rst, en, sample, x,
    output y
);

    wire [2:0] D, Q;

    assign D[2] = Q[1] & Q[0] & x;

    assign D[1] = (Q[0] & ~x) |
                  (~Q[2] & ~Q[0] & ~x) |
                  (Q[1] & ~Q[0] & x);

    assign D[0] = (~Q[0] & x) |
                  (~Q[2] & ~Q[1] & x);

    dff d1(clk, rst, sample & en, D[0], Q[0]);
    dff d2(clk, rst, sample & en, D[1], Q[1]);
    dff d3(clk, rst, sample & en, D[2], Q[2]);

    assign y = Q[2] & (~Q[1]) & (~Q[0]);

endmodule
