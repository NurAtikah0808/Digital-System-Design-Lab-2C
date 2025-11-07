module mux2to1 (w0, w1, s, f);
    input  s, w0, w1;
    output f;

    assign f = s ? w1 : w0;
endmodule
