`timescale 1ns/1ns
module MuxIf1_Q2(input a, b, s, e, output y);

    assign #(27, 30) y = e ? (a & ~s) | (b & s) : 1'b0;

endmodule