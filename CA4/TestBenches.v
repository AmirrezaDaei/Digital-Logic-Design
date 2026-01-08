`timescale 1ns/1ns

module Q1_TB();
    reg D = 1'b0, R = 1'b1, clk = 1'b0;
    wire Q;

    Q1 uut1(.Q(Q), .R(R), .clk(clk), .D(D));
    
    initial begin
        repeat(16) #59 clk = ~clk;
        repeat(16) #91 clk = ~clk;
        repeat(16) #24 clk = ~clk;
    end

    initial begin
        D = 1'b1; #200;
        repeat(8) #93 D = ~D;
        // #51 D = 1'b0;
        repeat(6) #61 R = ~R;
        repeat(20) #73 D = ~D;
    end

endmodule

module Q5_Q8_Q10_TB();
    reg sIn = 1'b1, clk = 1'b0, R = 1'b1, inz = 1'b1;
    reg [1:0] M = 2'b0;
    wire [7:0] Qout1, Qout2, Qout3;

    MSRR8_Q5 uut1(.sIn(sIn), .clk(clk), .R(R), .inz(inz), .M(M), .out(Qout1));
    MSRR8_Q8 uut2(.sIn(sIn), .clk(clk), .R(R), .inz(inz), .M(M), .out(Qout2));
    MSRR8_Q10 uut3(.sIn(sIn), .clk(clk), .R(R), .inz(inz), .M(M), .out(Qout3));

    initial begin
        #40;
        repeat(16) #59 clk = ~clk;
        repeat(16) #91 clk = ~clk;
        repeat(16) #24 clk = ~clk;
    end

    initial begin
        #10;
        #20 R = ~R;
        #20 R = ~R;
        //repeat(4) #10 sIn = ~sIn;
        #13 M = 2'b01;
        // repeat(8) #10 sIn = ~sIn;
        #42 R = ~R;
        #42 R = ~R;
        #17 M = 2'b10;
        repeat(8) #37 sIn = ~sIn;
        #17 M = 2'b10;
        #42 R = ~R;
        #42 R = ~R;
        repeat(8) #37 sIn = ~sIn;
        #17 M = 2'b11;
        repeat(8) #37 sIn = ~sIn;
    end
endmodule

module Q7_Q9_TB();
    reg D = 1'b1, clk = 1'b0, R = 1'b1, inz = 1'b1;
    wire Q1, Q2;

    DFF uut1(.Q(Q1), .R(R), .inz(inz), .clk(clk), .D(D));
    DFF2 uut2(.Q(Q2), .R(R), .inz(inz), .clk(clk), .D(D));

    initial begin
        repeat(16) #59 clk = ~clk;
        repeat(16) #91 clk = ~clk;
        repeat(16) #24 clk = ~clk;
    end

    initial begin
        D = 1'b1; #200;
        repeat(8) #93 D = ~D;
        // #51 D = 1'b0;
        repeat(6) #61 R = ~R;
        repeat(20) #73 D = ~D;
    end
endmodule