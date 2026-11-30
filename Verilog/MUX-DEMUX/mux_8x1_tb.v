module mux_8x1_tb;
    reg [7:0] I_tb;
    reg [2:0] sel_tb;
    wire Y_tb;

    mux_8x1 dut (
        .I(I_tb),
        .sel(sel_tb),
        .Y(Y_tb)
    );
    integer i;
    initial begin
        I_tb = 8'hAB;

        $monitor("I=%h sel=%b Y=%b",
                  I_tb, sel_tb, Y_tb);

        for (i = 0; i < 8; i = i + 1) begin
            sel_tb = i;
            #10;
        end

        $finish;
    end

endmodule
