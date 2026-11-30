module encoder_8x3 (
    input [7:0] I,
    output [2:0] Y
);

    wire [4:0] w;
  
    or or1 (w[0], I[4], I[5]);
    or or2 (w[1], I[6], I[7]);
    or or3 (w[2], I[2], I[3]);
    or or4 (w[3], I[1], I[3]);
    or or5 (w[4], I[5], I[7]);
    or or6 (Y[2], w[0], w[1]);
    or or7 (Y[1], w[1], w[2]);
    or or8 (Y[0], w[3], w[4]);

endmodule
