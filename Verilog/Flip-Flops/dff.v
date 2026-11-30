module dff (
    input D, clk, rst,
    output Q, Qbar
);

    reg Qr;
    always @(posedge clk) begin
        if (rst)
            Qr <= 1'b0;
        else
            Qr <= D;
    end
    assign Q = Qr;
    assign Qbar = ~Qr;

endmodule
