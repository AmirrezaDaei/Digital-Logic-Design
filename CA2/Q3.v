`timescale 1ns/1ns

module TriStateNand(input a, b, e, output w);
    supply1 vdd;
    supply0 gnd;

    wire i, j, k, l;

    pmos #(5, 6, 7) T1(i, vdd, a);
    pmos #(5, 6, 7) T2(i, vdd, b);
    pmos #(5, 6, 7) T3(w, i, l);
    not #(5, 7) inv(l, e);
    nmos #(3, 4, 5) T4(j, gnd, a);
    nmos #(3, 4, 5) T5(k, j, b);
    nmos #(3, 4, 5) T6(w, k, e);

endmodule

module MuxIf1_Q3 (input a, b, s, oe, output y);
    wire i, j, k;

    not #(5, 7) inv(k, s);
    nand2 g1(k, a, i);
    nand2 g2(s, b, j);
    TriStateNand g3(i, j, oe, y);

endmodule