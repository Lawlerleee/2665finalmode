module MainCode (

	input CLK_50MHz,
	input rst_n,
	input SW0,
	input KEY1,
	output [6:0] HexH,
	output [6:0] HexL,
	output Green,
	output Red,
	output Amber
	
);
	wire CLK_1Hz;
	wire CLK_blink;
	wire [5:0] ControlSignal;
	wire [3:0] Count;

    // ClockDivider
	ClockDivider clk_div (
		CLK_50MHz,
		rst_n,
		CLK_1Hz,
		CLK_blink
	);

    // CoreLogic
	CoreLogic core (
		CLK_1Hz,
		1'b0,
		rst_n,
		SW0,
		KEY1,
		ControlSignal
	);

    // Decoder
	Decoder dec (
		ControlSignal,
		SW0,
		CLK_blink,
		Count,
		Green,
		Red,
		Amber
    );

    // SevenSegDisplay
	SevenSegDisplay seg (
		Count,
		HexH,
		HexL
    );

endmodule