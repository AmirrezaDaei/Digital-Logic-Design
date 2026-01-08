`timescale 1ns/1ns
module MuxIf1_Q4(input a, b, s, e, output y);

    assign #(28, 31, 12) y = e ? (a & ~s) | (b & s) : 1'bZ;

endmodule