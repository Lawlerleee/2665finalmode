`timescale 1 ns / 100 ps

module ClockDivider_tb;

	reg CLK_50MHz;
	reg rst_n;
	wire CLK_1Hz;
	wire CLK_blink;

	initial CLK_50MHz = 1'b0;

	always begin
		#10;
		CLK_50MHz <= ~CLK_50MHz;
	end

	initial begin
		rst_n = 1'b0;
		#20
		rst_n = 1'b1;
		#2000
		$stop;
	end

	ClockDivider dut (
		CLK_50MHz,
		rst_n,
		CLK_1Hz,
		CLK_blink
	);
	
	initial begin
		rst_n = 1'b0;
		#50
		rst_n = 1'b1;
		#2000
		$display("CLK_1Hz=%b CLK_blink=%b", CLK_1Hz, CLK_blink);
		#2000
		$display("CLK_1Hz=%b CLK_blink=%b", CLK_1Hz, CLK_blink);
		#2000
		$display("CLK_1Hz=%b CLK_blink=%b", CLK_1Hz, CLK_blink);
		$stop;
	end

endmodule