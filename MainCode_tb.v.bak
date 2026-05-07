`timescale 1 ns / 100 ps

module MainCode_tb;

	reg CLK_50MHz;
	reg rst_n;
	wire [6:0] HexH;
	wire [6:0] HexL;
	wire Green;
	wire Red;
	wire Amber;

	initial CLK_50MHz = 1'b0;

	always begin
		#10;
		CLK_50MHz <= ~CLK_50MHz;
	end

	MainCode dut (
	CLK_50MHz,
	rst_n,
	HexH,
	HexL,
	Green,
	Red,
	Amber
	);

	initial begin
		rst_n = 1'b0;
		#20
		rst_n = 1'b1;

		#200
		$display("HexH=%b HexL=%b R=%b G=%b A=%b", HexH, HexL, Red, Green, Amber);
		#200
		$display("HexH=%b HexL=%b R=%b G=%b A=%b", HexH, HexL, Red, Green, Amber);
		#200
		$display("HexH=%b HexL=%b R=%b G=%b A=%b", HexH, HexL, Red, Green, Amber);
		#200
		$display("HexH=%b HexL=%b R=%b G=%b A=%b", HexH, HexL, Red, Green, Amber);

		$stop;
	end

endmodule