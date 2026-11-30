module jkff (
    input J, K, clk, rst,
    output Q, Qbar
);
    reg Qr;
    always @(posedge clk) begin
        if (rst)
            Qr <= 1'b0;
        else begin
            case ({J,K})
                2'b00: Qr <= Qr;   // Hold
                2'b01: Qr <= 1'b0; // Reset
                2'b10: Qr <= 1'b1; // Set
                2'b11: Qr <= ~Qr;  // Toggle
            endcase
        end
    end

    assign Q = Qr;
    assign Qbar = ~Qr;

endmodule
