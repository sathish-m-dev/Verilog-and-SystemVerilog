module encoder_8x3_tb;
    reg [7:0] I;
    wire [2:0] Y;
    encoder_8x3 dut (
        .I(I),
        .Y(Y)
    );

    integer i;
    initial begin
        $monitor("I=%b, Y=%b", I, Y);

        for (i = 0; i < 8; i = i + 1) begin
            I = 1 << i;
            #10;
        end

        $finish;
    end

endmodule
