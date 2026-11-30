`timescale 1ns / 1ps
module johnson_counter_divider_tb;
    reg clk, clr;
    wire [3:0] q, qn;
    johnson_counter_divider #(
        .DIV_COUNT(3)
    ) dut (
        .clk(clk),
        .clr(clr),
        .q(q),
        .qn(qn)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    initial begin
        clr = 1'b1;
        #12;
        clr = 1'b0;

        #500;
        $finish;
    end
    initial begin
        $monitor(
            "Time=%0t clk=%b clr=%b q=%b qn=%b",
            $time, clk, clr, q, qn
        );
    end

endmodule
