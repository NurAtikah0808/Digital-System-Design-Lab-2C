module decoder_7seg (m, dis);
    input  [3:0] m;
    output reg [6:0] dis;

    always @ (m)
        case (m)
            0: dis = 7'b1000000; // 0
            1: dis = 7'b1111001; // 1
            2: dis = 7'b0100100; // 2
            3: dis = 7'b0110000; // 3
            4: dis = 7'b0011001; // 4
            5: dis = 7'b0010010; // 5
            6: dis = 7'b0000010; // 6
            7: dis = 7'b1111000; // 7
            8: dis = 7'b0000000; // 8
            9: dis = 7'b0010000; // 9
            default: dis = 7'b1111111; // blank
        endcase
endmodule
