module my_ALU_Q1(input signed [15:0] inA, inB, input [2:0] opc, input inC, output reg signed [15:0] outW, output zer, neg);
    always @(inA, inB, inC, opc) begin
        outW = 16'b0;
        case(opc)
            3'd0: outW = inA + inB + inC;
            3'd1: outW = inA + 16'd1;
            3'd2: outW = (inA > inB) ? inA : inB;
            3'd3: outW = inA + (inB >>> 1);
            3'd4: outW = inA & inB;
            3'd5: outW = inA | inB;
            3'd6: outW = ~inA;
            default: outW = 16'b0;
        endcase   
    end

    assign zer = (outW == 16'b0) ? 1'b1 : 1'b0;
    assign neg = outW[15];
endmodule


module my_ALU_Q2(input signed [15:0] inA, inB, input[2:0] opc, input inC, output reg signed [15:0] outW, output zer, neg);
    wire signed [15:0] B, T, Bin;
    wire abars, C;

    assign abars = (opc == 3'd2) ? 1'b1 : 1'b0;
    assign Bin = {16{abars}} ^ B;

    assign B =  (opc == 3'd1) ? 16'd1 :
                (opc == 3'd3) ? (inB >>> 1) :
                inB;
    
    assign C = (opc == 3'd0) ? inC : 1'b0;
    assign T = inA + Bin + abars + C;

    always @(inA, inB, inC, opc) begin
        outW = 16'b0;
        case(opc)
            3'd0: outW = T;
            3'd1: outW = T;
            3'd2: outW = (T[15] == 1'b0) ? inA : inB;
            3'd3: outW = T;
            3'd4: outW = inA & inB;
            3'd5: outW = inA | inB;
            3'd6: outW = ~inA;
            default: outW = 16'b0;
        endcase
    end

    assign zer = (outW == 16'b0);
    assign neg = outW[15];
endmodule
