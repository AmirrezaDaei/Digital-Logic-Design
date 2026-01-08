`timescale 1ns/1ns
module nand2TB();
    wire ww1, ww2;
    reg aa = 0, bb = 0;
    nand2 uut1(aa, bb, ww1);
    nand2gate uut2(aa, bb, ww2);
    initial begin
        repeat(200) #79 aa = ~aa;
    end
    initial begin
        repeat(200) #131 bb = ~bb;
    end

endmodule