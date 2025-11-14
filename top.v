module top(
    input btnU, btnC,
    output [6:0]led
    );

wire reset;

T_Flipflop half(
    .Clk(btnC),
    .reset(btnU),
    .T(1'b1),
    .Q(led[0])
);


T_Flipflop quarter(
    .Clk(led[0]),
    .reset(btnU),
    .T(1'b1),
    .Q(led[1])
); 


T_Flipflop eighth(
    .reset(btnU),
    .Clk(led[1]),
    .T(1'b1),
    .Q(led[2])
    );







wire adder_0_output;

wire dflip_out_0;

D_Flipflop Bit_0(
    .D(adder_0_output),
    .reset(comparator_out),
    .Clk(btnC),
    .Q(dflip_out_0)
    );

assign led[3] = dflip_out_0;
wire adder_Cout_0;

full_adder adder_bit_0(
    .A(dflip_out_0),
    .B(1'b0),
    .Cin(1'b1),
    .Y(adder_0_output),
    .Cout(adder_Cout_0)
);

wire adder_1_output;

wire dflip_out_1;

D_Flipflop Bit_1 (
    .D(adder_1_output),
    .reset(comparator_out),
    .Clk(btnC),
    .Q(dflip_out_1)
    );

assign led[4] = dflip_out_1;
wire adder_Cout_1;

full_adder adder_bit_1(
    .A(dflip_out_1),
    .B(1'b0),
    .Cin(adder_Cout_0),
    .Y(adder_1_output),
    .Cout(adder_Cout_1)
);

wire adder_2_output;

wire dflip_out_2;

D_Flipflop Bit_2 (
    .D(adder_2_output),
    .reset(comparator_out),
    .Clk(btnC),
    .Q(dflip_out_2)
    );

assign led[5] = dflip_out_2;

full_adder adder_bit_2(
    .A(dflip_out_2),
    .B(1'b0),
    .Cin(adder_Cout_1),
    .Y(adder_2_output)
);
wire [2:0] detector;

assign detector[0] = dflip_out_0;
assign detector[1] = dflip_out_1;
assign detector[2] = dflip_out_2;

wire comparator_out;

assign comparator_out = detector[0] &detector[2];

wire din;
assign din = comparator_out ^ led[6];

D_Flipflop final(
    .D(din),
    .Clk(btnC),
    .reset(reset),
    .Q(led[6])
);
endmodule
