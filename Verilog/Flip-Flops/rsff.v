module rsff (
    input R, S,
    output Q, Qbar
);

    reg Qr;
    always @(*) begin
        case ({R,S})
            2'b01: Qr = 1'b1;  // Set
            2'b10: Qr = 1'b0;  // Reset
            2'b00: Qr = Qr;    // Hold
            2'b11: Qr = 1'bx;  // Invalid
        endcase
    end
    assign Q = Qr;
    assign Qbar = ~Qr;

endmodule
