module newcircuitA (s, cout, w);
    input  [3:0] s;
    input        cout;
    output reg [3:0] w;

    always @ (*)
        case ({cout, s})
            5'b01010: w = 4'b0000; // 10 -> 0  (tens handled elsewhere)
            5'b01011: w = 4'b0001; // 11 -> 1
            5'b01100: w = 4'b0010; // 12 -> 2
            5'b01101: w = 4'b0011; // 13 -> 3
            5'b01110: w = 4'b0100; // 14 -> 4
            5'b01111: w = 4'b0101; // 15 -> 5
            5'b10000: w = 4'b0110; // 16 -> 6
            5'b10001: w = 4'b0111; // 17 -> 7
            5'b10010: w = 4'b1000; // 18 -> 8
            5'b10011: w = 4'b1001; // 19 -> 9
            default:  w = s;       // pass-through for 0..9
        endcase
endmodule
