module moore_sv(input serIn, clk, rst, output detOut);
    
    typedef enum logic [2:0] {
        A, B, C, D, E, F
    } state;

    state cur, next;

    always @(posedge clk or posedge rst) begin
        if(rst)
            cur <= A;
        else
            cur <= next;
    end

    always @(cur, serIn) begin
        next = A;
        case(cur)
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

module mealy_sv(input serIn, clk, rst, output detOut);
    
    typedef enum logic [2:0] {
        A, B, C, D, E
    } state;

    state cur, next;

    always @(posedge clk or posedge rst) begin
        if(rst)
            cur <= A;
        else
            cur <= next;
    end

    always @(cur, serIn) begin
        next = A;
        case(cur)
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

