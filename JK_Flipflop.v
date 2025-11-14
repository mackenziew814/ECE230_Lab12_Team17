module JK_Flipflop (
    input J,
    input K,
    input reset,
    input Clk,
    output Q,
    output NotQ
    );
    
wire DInput;

assign DInput = (~K & Q) | (J & NotQ);

D_Flipflop DFlip(
    .D(DInput),
    .reset(reset),
    .Clk(Clk),
    .Q(Q),
    .NotQ(NotQ));
  
endmodule 