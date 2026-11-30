module half_add (
    input A, B,
    output sum, carry
);
    xor xor1 (sum, A, B);
    and and1 (carry, A, B);

endmodule
