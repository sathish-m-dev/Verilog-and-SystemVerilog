module mux_8x1 (
    input [7:0] I,
    input [2:0] sel,
    output Y
);
    wire a0, a1, a2, a3;
    wire a4, a5, a6, a7;

    and (a0, ~sel[2], ~sel[1], ~sel[0], I[0]);
    and (a1, ~sel[2], ~sel[1],  sel[0], I[1]);
    and (a2, ~sel[2],  sel[1], ~sel[0], I[2]);
    and (a3, ~sel[2],  sel[1],  sel[0], I[3]);
    and (a4,  sel[2], ~sel[1], ~sel[0], I[4]);
    and (a5,  sel[2], ~sel[1],  sel[0], I[5]);
    and (a6,  sel[2],  sel[1], ~sel[0], I[6]);
    and (a7,  sel[2],  sel[1],  sel[0], I[7]);
    or (Y, a0, a1, a2, a3, a4, a5, a6, a7);

endmodule
