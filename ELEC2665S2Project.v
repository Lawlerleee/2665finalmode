`timescale 1 ns / 100 ps

module ClockDivider_tb;

	reg CLK_50MHz;
	reg rst_n;
	wire CLK_1Hz;

	initial CLK_50MHz = 1'b0;

	always begin
		#10;
		CLK_50MHz <= ~CLK_50MHz;
	end

	initial begin
		rst_n = 1'b0;
		#20
		rst_n = 1'b1;
		#10000000
		rst_n = 1'b0;
		#20
		$stop;
	end

	ClockDivider dut (
		CLK_50MHz,
		rst_n,
		CLK_1Hz
	);

endmodule