`timescale 1ns/1ns

module ALU_TB();
    reg [15:0] inA, inB;
    reg inC;
    reg [2:0] opc;
    wire zer1, zer2, zer3, zer4, neg1, neg2, neg3, neg4;
    wire [15:0] outW1, outW2, outW3, outW4;

    my_ALU_Q1 uut1(.inA(inA), .inB(inB), .inC(inC), .opc(opc), .outW(outW1), .zer(zer1), .neg(neg1));
    ALU_Q1 uut2(.inA(inA), .inB(inB), .inC(inC), .opc(opc), .outW(outW2), .zer(zer2), .neg(neg2));
    my_ALU_Q2 uut3(.inA(inA), .inB(inB), .inC(inC), .opc(opc), .outW(outW3), .zer(zer3), .neg(neg3));
    ALU_Q2 uut4(.inA(inA), .inB(inB), .inC(inC), .opc(opc), .outW(outW4), .zer(zer4), .neg(neg4));

    initial begin
        repeat(40) begin   
            inA = $random;
            inB = $random;
            inC = $random % 2;
            opc = $random % 8;
            #150;
        end

    end
endmodule