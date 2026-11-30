module logic_unit (
    input a, b,
    output [6:0] y
);

    and  a1  (y[0], a, b);
    or   o1  (y[1], a, b);
    not  n1  (y[2], a);
    nand na1 (y[3], a, b);
    nor  no1 (y[4], a, b);
    xor  x1  (y[5], a, b);
    xnor xn1 (y[6], a, b);

endmodule
