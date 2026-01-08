`timescale 1ns/1ns

// reset is asynchronous active-low
module Q1(output Q, input D, R, clk);
    wire i, j, k;

    nand #8 N1(i, D, clk);
    nand #8 N2(j, i, clk);
    nand #8 N3(Q, i, k);
    nand #12 N4(k, j, R, Q);

endmodule

module Q4(output Q, input D, R, clk, inz);
    wire i, j, k, l;
    
    and (l, inz, D);
    nand #8 N1(i, l, clk);
    nand #8 N2(j, i, clk);
    nand #8 N3(Q, i, k);
    nand #12 N4(k, j, R, Q);

endmodule

module MSRR8_Q5(input sIn, inz, clk, R, input [1:0] M, output [7:0] out);
    wire [7:0] jin, jout;
    
    assign jin = (M == 2'b00) ? out :
                 (M == 2'b01) ? {1'b0, out[7:1]} :
                 (M == 2'b10) ? {out[0], out[7:1]} :
                 (M == 2'b11) ? {sIn, sIn, out[7:2]} : 8'bx;

    genvar i;
    generate
        for(i = 0; i < 8; i = i + 1) begin
            Q4 latch(.Q(jout[i]), .D(jin[i]), .R(R), .clk(clk), .inz(inz));
        end
    endgenerate

    assign out = jout;
endmodule

module DFF(input D, inz, clk, R, output Q);
    wire i, inv_clk;

    assign inv_clk = ~clk;

    Q4 master(.Q(i), .D(D), .R(R), .clk(clk),   .inz(inz));
    Q4 slave(.Q(Q), .D(i), .R(R), .clk(inv_clk), .inz(1'b1));

endmodule

module MSRR8_Q8(input sIn, inz, clk, R, input [1:0] M, output [7:0] out);
    wire [7:0] jin, jout;
    
    assign jin = (M == 2'b00) ? out :
                 (M == 2'b01) ? {1'b0, out[7:1]} :
                 (M == 2'b10) ? {out[0], out[7:1]} :
                 (M == 2'b11) ? {sIn, sIn, out[7:2]} : 8'bx;

    genvar i;
    generate
        for(i = 0; i < 8; i = i + 1) begin
            DFF FF(.Q(jout[i]), .D(jin[i]), .R(R), .clk(clk), .inz(inz));
        end
    endgenerate

    assign out = jout;
endmodule

module DFF2(input D, inz, clk, R, output reg Q);
    always @(negedge clk, negedge R) begin
        if(~R) Q <= 1'b0;
        else if (~clk) Q <= (~inz) ? 1'b0 : D;
    end
endmodule

module MSRR8_Q10(input sIn, inz, clk, R, input [1:0] M, output [7:0] out);
    wire [7:0] jin, jout;
    
    assign jin = (M == 2'b00) ? out :
                 (M == 2'b01) ? {1'b0, out[7:1]} :
                 (M == 2'b10) ? {out[0], out[7:1]} :
                 (M == 2'b11) ? {sIn, sIn, out[7:2]} : 8'bx;

    genvar i;
    generate
        for(i = 0; i < 8; i = i + 1) begin
            DFF2 FF(.Q(jout[i]), .D(jin[i]), .R(R), .clk(clk), .inz(inz));
        end
    endgenerate

    assign out = jout;
endmodule