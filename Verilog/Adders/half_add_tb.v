`timescale 1ns / 1ps
module half_add_tb;
    reg A, B;
    wire sum, carry;
    half_add dut (A, B, sum, carry);
    integer i;
    initial begin
        $monitor("A=%b B=%b | SUM=%b CARRY=%b",
                  A, B, sum, carry);

        for (i = 0; i < 4; i = i + 1) begin
            {A, B} = i;
            #10;
        end

        $finish;
    end

endmodule
