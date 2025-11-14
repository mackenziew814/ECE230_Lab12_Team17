module T_Flipflop(
    input Clk,
    input T,
    input reset,
    output Q,
    output NotQ
    );
        
JK_Flipflop JKFlip(
    .J(T),
    .K(T),
    .reset(reset),
    .Clk(Clk),
    .Q(Q),
    .NotQ(NotQ));
    
endmodule
