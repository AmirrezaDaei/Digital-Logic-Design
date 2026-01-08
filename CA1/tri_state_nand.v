`timescale 1ns/1ns

module tri_state_nand(input a, b, c, output w);
    supply1 vdd;
    supply0 gnd;

    wire i, j, k, l;

    pmos #(5, 6, 7) T1(i, vdd, a);
    pmos #(5, 6, 7) T2(i, vdd, b);
    pmos #(5, 6, 7) T3(w, i, l);
    not #(5, 7) inv(l, c);
    nmos #(3, 4, 5) T4(j, gnd, a);
    nmos #(3, 4, 5) T5(k, j, b);
    nmos #(3, 4, 5) T6(w, k, c);

endmodule

module tri_state_nand_gate(input a, b, c, output w);

wire nand_out;

nand (nand_out, a, b);
bufif1 #(15, 14, 12) (w, nand_out, c);

endmodule