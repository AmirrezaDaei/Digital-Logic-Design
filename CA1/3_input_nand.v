`timescale 1ns/1ns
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

module nand3gate(input a, b, c, output w);
    nand #(15, 12) (w, a, b, c);

endmodule