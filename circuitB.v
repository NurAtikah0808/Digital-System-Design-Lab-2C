module circuitB (z, dis1);
    input  z;
    output reg [6:0] dis1;

    always @ (z)
        case (z)
            1'b0: dis1 = 7'b1111111; // blank
            1'b1: dis1 = 7'b1111001; // shows '1'
            default: dis1 = 7'b1111111;
        endcase
endmodule
