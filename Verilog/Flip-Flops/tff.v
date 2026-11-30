module tff (
    input T, clk, rst,
    output Q, Qbar
);

    reg Qr;
    always @(posedge clk) begin
        if (rst)
            Qr <= 1'b0;
        else if (T)
            Qr <= ~Qr;
        else
            Qr <= Qr;
    end
    assign Q = Qr;
    assign Qbar = ~Qr;

endmodule
