`timescale 1 ns / 100 ps

module DTypeFF_tb;

	reg CLK;
	reg rst_n;
	reg D;
	wire Q;
	wire Q_bar;
	
	
	initial CLK = 1'b0;
	always begin
		#10;
		CLK <= ~CLK;
	end

	initial begin
		rst_n = 1'b0;
		D <= 1'b0;
		#20
		rst_n = 1'b1;
		 D = 1'b1;
		#20
		D <= 1'b0;
		#20
		$stop;
	end

	DTypeFF dut (
		CLK,
		rst_n,
		D,
		Q,
		Q_bar
	);

endmodule