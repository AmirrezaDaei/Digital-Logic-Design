`timescale 1ns/1ns

module MuxIf1_Q3_TB();
    reg aa = 1, bb = 1, ss = 1, oe = 1;
    wire yy1, yy2;

    MuxIf1_Q3 uut1(aa, bb, ss, oe, yy1);
    MuxIf1_Q4 uut2(aa, bb, ss, oe, yy2);

    initial begin
        repeat(2) #70 oe = ~oe;
        repeat(2) #70 ss = ~ss;
        #70 bb = ~bb;
        repeat(2) #70 ss = ~ss;
        #70 aa = ~aa;
        #70;
    end
endmodule