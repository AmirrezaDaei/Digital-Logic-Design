`timescale 1ns/1ns

module SeqTB();
    logic clk = 0;
    logic rst = 0;
    logic serIn;
    logic detOut1, detOut2, detOut3, detOut4;

    moore_sv uut1(serIn, clk, rst, detOut1);
    // synthesized_moore uut2(serIn, clk, rst, detOut2);
    mealy_sv uut3(serIn, clk, rst, detOut3);
    // synthesized_mealy uut4(serIn, clk, rst, detOut4);

    initial begin
        repeat(60) #25 clk = ~clk;
    end 

    task send_bit(input logic bit_in);
            serIn = bit_in;
            #60; 
    endtask

    initial begin
        clk = 0;
        rst = 0;
        serIn  = 0;

        #50 rst = 1;
        #50 rst = 0;

        send_bit(0);
        send_bit(0);

        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        serIn = 0;
        #10 serIn = 1;

        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        send_bit(0);  
        send_bit(1);
        send_bit(1);
        send_bit(0);  

        send_bit(0);
        send_bit(1);
        send_bit(1);
        send_bit(0);
        send_bit(1);

        #50;

    end

endmodule