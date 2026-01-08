`timescale 1ns/1ns

module nand2(input a, b, output w);
    supply1 vdd;
    supply0 gnd;
    
    wire i;

    pmos #(5, 6, 7) T1(w, vdd, a);
    pmos #(5, 6, 7) T2(w, vdd, b);
    nmos #(3, 4, 5) T3(w, i, b);
    nmos #(3, 4, 5) T4(i, gnd, a);

endmodule

module nand3(input a, b, c, output w);
    supply1 vdd;
    supply0 gnd;

    wire i, j;

    pmos #(5, 6, 7) T1(w, vdd, a);
    pmos #(5, 6, 7) T2(w, vdd, b);
    pmos #(5, 6, 7) T3(w, vdd, c);
    nmos #(3, 4, 5) T4(w, j, c);
    nmos #(3, 4, 5) T5(j, i, b);
    nmos #(3, 4, 5) T6(i, gnd, a);

endmodule

module MuxIf1_Q1(input a, b, s, e, output y);
    wire i, j, k;

    not #(5, 7) inv(k, s);
    nand3 g1(k, e, a, i);
    nand3 g2(e, b, s, j);
    nand2 g3(i, j, y);

endmodule