`timescale 1 ns / 100 ps

module Multiplexer_tb;

	reg A0, A1, sel;
	wire X;

	initial CLK = 1'b0;

	Mux2to1 dut (A0, A1, sel, X);

	initial begin
        // sel=0 A0
		A0 = 1'b0; A1 = 1'b1; sel = 1'b0;
		#20
		$display("sel=0, A0=0, A1=1: X=%b (0)", X);

		A0 = 1'b1; A1 = 1'b0; sel = 1'b0;
		#20
		$display("sel=0, A0=1, A1=0: X=%b (1)", X);

        // sel=1 A1
		A0 = 1'b0; A1 = 1'b1; sel = 1'b1;
		#20
		$display("sel=1, A0=0, A1=1: X=%b (1)", X);

		A0 = 1'b1; A1 = 1'b0; sel = 1'b1;
		#20
		$display("sel=1, A0=1, A1=0: X=%b (0)", X);

		$stop;
	end

endmodule