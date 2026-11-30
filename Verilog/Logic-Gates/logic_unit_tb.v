module logic_unit_tb;
    reg a, b;
    wire [6:0] y;

    logic_unit dut (
        .a(a),
        .b(b),
        .y(y)
    );
    integer i;
    initial begin
        $display("A B | AND OR NOT NAND NOR XOR XNOR");
        $monitor("%b %b | %b   %b  %b   %b    %b   %b   %b",
                  a, b, y[0], y[1], y[2],
                  y[3], y[4], y[5], y[6]);
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i;
            #10;
        end
        $finish;
    end
endmodule
