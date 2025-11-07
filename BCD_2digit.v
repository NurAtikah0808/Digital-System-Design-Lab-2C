module BCD_2digit (a, b, c4, d2, d1);
    input  [3:0] a, b;
    input        c4;
    output [6:0] d2, d1;

    wire z2, gr, c8;
    wire [3:0] m, w, s;

    add_4bit   add1 (a, b, c4, s, c8);
    comparator cmp1 (s, 4'b1001, gr);

    assign z2 = c8 | gr;

    newcircuitA fix1 (s, c8, w);
    circuitB    tens (z2, d2);

    mux2to1 w3 (s[3], w[3], z2, m[3]);
    mux2to1 w2 (s[2], w[2], z2, m[2]);
    mux2to1 w1 (s[1], w[1], z2, m[1]);
    mux2to1 w0 (s[0], w[0], z2, m[0]);

    decoder_7seg seg1 (m, d1);
endmodule
