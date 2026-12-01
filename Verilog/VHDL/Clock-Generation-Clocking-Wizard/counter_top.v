module counter_top (
    input clk,
    input rst,
    input en,
    output [2:0] Q1,
    output [2:0] Q2,
    output [2:0] Q3
);

    wire clk1, clk2, clk3;
    clk_wiz_0 clk_wiz_inst (
        .clk_in1(clk),
        .reset(rst),
        .clk_out1(clk1),
        .clk_out2(clk2),
        .clk_out3(clk3),
        .locked()
    );

    count_13570246 c1 (clk1, ~rst, en, Q1);
    count_13570246 c2 (clk2, ~rst, en, Q2);
    count_13570246 c3 (clk3, ~rst, en, Q3);

endmodule
