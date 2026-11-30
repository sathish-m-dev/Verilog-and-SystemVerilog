module demux_1x8 (
    input I,
    input [2:0] sel,
    output [7:0] Y
);

    and (Y[0], ~sel[2], ~sel[1], ~sel[0], I);
    and (Y[1], ~sel[2], ~sel[1],  sel[0], I);
    and (Y[2], ~sel[2],  sel[1], ~sel[0], I);
    and (Y[3], ~sel[2],  sel[1],  sel[0], I);
    and (Y[4],  sel[2], ~sel[1], ~sel[0], I);
    and (Y[5],  sel[2], ~sel[1],  sel[0], I);
    and (Y[6],  sel[2],  sel[1], ~sel[0], I);
    and (Y[7],  sel[2],  sel[1],  sel[0], I);

endmodule
