`timescale 1 ns / 100 ps

module CounterUnit_tb;

	reg CLK;
	reg [3:0] Setting;
	reg rst_n;
	wire [3:0] Count;

	always begin
		#10;
		CLK <= ~CLK;
	end

	initial begin
		CLK = 1'b0;
		rst_n = 1'b0;
		Setting = 4'd10;
		
		#20
		$display("Count=%d (0)", Count);

		rst_n = 1'b1;
		#20
		$display("Count=%d (1)", Count);
		#20
		$display("Count=%d (2)", Count);
		#20
		$display("Count=%d (3)", Count);
		#20
		$display("Count=%d (4)", Count);
		#20
		$display("Count=%d (5)", Count);
		#20
		$display("Count=%d (6)", Count);
		#20
		$display("Count=%d (7)", Count);
		#20
		$display("Count=%d (8)", Count);
		#20
		$display("Count=%d (9)", Count);
		#20
		$display("Count=%d (10)", Count);

		rst_n = 1'b0;
		#20
		$display("Count=%d (0)", Count);

		$stop;
	end

	CounterUnit dut (
		CLK,
		Setting,
		rst_n,
		Count
	);

endmodule