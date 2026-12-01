`timescale 1ns / 1ps
module count_13570246_tb;
    reg clk, rst, en;
    wire [2:0] Q1, Q2, Q3;
    counter_top DUT (
        clk,
        rst,
        en,
        Q1,
        Q2,
        Q3
    );
    always #5 clk = ~clk;
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        en = 1'b0;
        #10;
        rst = 1'b0;
        #10;
        en = 1'b1;
        #200;
        en = 1'b0;
        #30;
        $finish;

    end
endmodule
