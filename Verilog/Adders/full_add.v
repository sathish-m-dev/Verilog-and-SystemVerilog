module full_add (
    input A, B, Cin,
    output sum, carry
);
wire w1, w2, w3;

xor x1 (sum, A, B, Cin);
and a1 (w1, A, B);
xor x2 (w2, A, B);
and a2 (w3, w2, Cin);
or o1 (carry, w1, w3);

endmodule
