module moore(input serIn, clk, rst,output detOut);
    localparam [2:0]
        A = 3'b000,
        B = 3'b001,
        C = 3'b010,
        D = 3'b011,
        E = 3'b100,
        F = 3'b101;

    reg [2:0] cur, next;

    always @(posedge clk or posedge rst) begin
        if (rst)
            cur <= A;
        else
            cur <= next;
    end

    always @(cur, serIn) begin
        next = A;
        case (cur)
            A: next = serIn ? B : A;
            B: next = serIn ? B : C;
            C: next = serIn ? D : A;
            D: next = serIn ? E : C;
            E: next = serIn ? B : F;
            F: next = serIn ? D : A;
            default: next = A;
        endcase
    end

    assign detOut = (cur == F) ? 1'b1 : 1'b0;

endmodule

module mealy(input serIn, clk, rst,output detOut);
    localparam [2:0]
        A = 3'b000,
        B = 3'b001,
        C = 3'b010,
        D = 3'b011,
        E = 3'b100;

    reg [2:0] cur, next;

    always @(posedge clk or posedge rst) begin
        if (rst)
            cur <= A;
        else
            cur <= next;
    end

    always @(cur, serIn) begin
        next = A;
        case (cur)
            A: next = serIn ? B : A;
            B: next = serIn ? B : C;
            C: next = serIn ? D : A;
            D: next = serIn ? E : C;
            E: next = serIn ? B : C;
            default: next = A;
        endcase
    end

    assign detOut = (cur == E) ? ~serIn : 1'b0;

endmodule