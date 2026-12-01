`timescale 1ns / 1ps
module sequence_detector_tb;
    reg clk;
    reg rst;
    reg en;
    reg sample;
    reg x;
    wire y;

    // Instantiate the sequence detector
    seqdet1011_fsm DUT (
        .clk(clk),
        .rst(rst),
        .en(en),
        .sample(sample),
        .x(x),
        .y(y)
    );

    // Clock generation
    always #5 clk = ~clk;
    // Apply one input bit per clock cycle
    task send_bit;
        input bit_value;
        begin
            @(negedge clk);
            x = bit_value;
            sample = 1'b1;
            @(negedge clk);
            sample = 1'b0;
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        en = 0;
        sample = 0;
        x = 0;

        // Reset
        #12;
        rst = 0;
        en = 1;
        // Apply sequence 1011
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        // Additional input for observation
        send_bit(0);
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        #20;
        $finish;

    end

    initial begin
        $monitor("Time=%0t rst=%b en=%b sample=%b x=%b y=%b",
                  $time, rst, en, sample, x, y);
    end

endmodule
