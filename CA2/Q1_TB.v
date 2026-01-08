`timescale 1ns/1ns

module MuxIf1_Q1_TB();
    reg ee = 1, aa = 1, bb = 1, ss = 0;
    wire yy1, yy2;

    MuxIf1_Q1 uut1(aa, bb, ss, ee, yy1);
    MuxIf1_Q2 uut2(aa, bb, ss, ee, yy2);

    initial begin
        repeat(2) #70 ss = ~ss;
        repeat(2) #70 ee = ~ee;
        #70 bb = ~bb;
        repeat(2) #70 ss = ~ss;
        #70 aa = ~aa;
        #70;
    end

endmodule