module demux_1x8_tb;
    reg I;
    reg [2:0] sel;
    wire [7:0] Y;

    demux_1x8 dut (
        .I(I),
        .sel(sel),
        .Y(Y)
    );
    integer i;
    initial begin
        I = 1'b1;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i;
            #10;
        end

        $finish;
    end

    initial
        $monitor("I=%0b, sel=%3b, Y=%8b",
                  I, sel, Y);

endmodule
