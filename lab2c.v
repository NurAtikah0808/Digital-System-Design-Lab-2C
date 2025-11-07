module lab2c (a, b, c0, d0, d1, d2);
    input  [7:0] a, b;
    input        c0;
    output [6:0] d0, d1, d2;

    wire z1, gr, cout;
    wire [3:0] m, w, s;

    add_4bit   add0 (a[3:0], b[3:0], c0, s[3:0], cout);
    comparator cmp0 (s[3:0], 4'b1001, gr);

    assign z1 = cout | gr;

    newcircuitA fix0 (s[3:0], cout, w[3:0]);

    mux2to1 w3 (s[3], w[3], z1, m[3]);
    mux2to1 w2 (s[2], w[2], z1, m[2]);
    mux2to1 w1 (s[1], w[1], z1, m[1]);
    mux2to1 w0 (s[0], w[0], z1, m[0]);

    decoder_7seg seg0 (m, d0);

    BCD_2digit next (a[7:4], b[7:4], z1, d2, d1);
endmodule
