module dff_divider (
    input d, clk, clr,
    output reg q,
    output qn
);

    initial begin
        q <= 1'b0;
    end

    always @(negedge clk or posedge clr) begin
        if (clr == 1'b1)
            q <= 1'b0;
        else
            q <= d;
    end

    assign qn = ~q;

endmodule

/***************/
module clock_divider #(
    parameter DIV_COUNT = 26'd49999999
)(
    input clk, clr,
    output reg clk_out
);

    reg [25:0] count;

    always @(posedge clk or posedge clr) begin
        if (clr == 1'b1) begin
            count <= 26'd0;
            clk_out <= 1'b0;
        end
        else if (count == DIV_COUNT) begin
            count <= 26'd0;
            clk_out <= ~clk_out;
        end
        else begin
            count <= count + 1'b1;
        end
    end

endmodule

/***********/
module johnson_counter_divider (
    input clk, clr,
    output [3:0] q,
    output [3:0] qn
);

    wire clk_out;

    clock_divider u_clk_div (
        clk, clr, clk_out
    );

    dff_divider m0(qn[3], clk_out, clr, q[0], qn[0]);
    dff_divider m1(q[0], clk_out, clr, q[1], qn[1]);
    dff_divider m2(q[1], clk_out, clr, q[2], qn[2]);
    dff_divider m3(q[2], clk_out, clr, q[3], qn[3]);

endmodule

