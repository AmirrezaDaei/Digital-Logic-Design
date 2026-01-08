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

module nand2gate(input a, b, output w);
    nand #(10, 8) (w, a, b);

endmodule