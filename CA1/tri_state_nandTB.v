`timescale 1ns/1ns

module tri_state_nandTB();
    wire ww1, ww2;

    reg aa = 0, bb = 0, cc = 0;

    tri_state_nand uut1(aa, bb, cc, ww1);
    tri_state_nand_gate uut2(aa, bb, cc, ww2);

    initial begin
        repeat(200) #79 aa = ~aa;
    end
    initial begin
        repeat(200) #131 bb = ~bb;
    end    
    initial begin
        repeat(200) #197 cc = ~cc;
    end

endmodule