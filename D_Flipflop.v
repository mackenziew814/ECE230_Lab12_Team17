module D_Flipflop (
    input D,
    input Clk,
    input reset,
    output reg Q,
    output NotQ
    );


initial begin
    Q<=0;
    end


always @(posedge Clk) begin
    if (reset) begin     Q <= 0; end
    else  begin     Q <= D; end
    end
    
assign NotQ = ~Q;

endmodule