module csa #(parameter N = 8)(
    input wire [N-1:0] A,
    input wire [N-1:0] B,
    input wire [N-1:0] C,
    output wire [N:0] Sum
);

    wire [N-1:0] sum_bits;
    wire [N-1:0] carry_bits;
    wire [N:0] carry_shifted;

    genvar i;

    generate
        for (i = 0; i < N; i = i + 1) begin : CSA_BITS

            assign sum_bits[i] =
                A[i] ^ B[i] ^ C[i];

            assign carry_bits[i] =
                (A[i] & B[i]) |
                (B[i] & C[i]) |
                (A[i] & C[i]);

        end
    endgenerate

    assign carry_shifted = {carry_bits, 1'b0};

    assign Sum = {1'b0, sum_bits} + carry_shifted;

endmodule
