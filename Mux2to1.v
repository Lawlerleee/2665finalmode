module Mux2to1 (
	input  wire A0,
	input  wire A1,
	input  wire sel,
	output wire X
);
	wire not_sel;
	wire w0, w1;

	not (not_sel, sel);
	and (w0, A0, not_sel);
	and (w1, A1, sel);
	or  (X, w0, w1);

endmodule
