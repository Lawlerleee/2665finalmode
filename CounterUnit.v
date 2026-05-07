//Note: You MUST Build the CoreLogic Module using this submodule
//Note: This CounterUnit MUST count upwards!

module CounterUnit (
	
	input CLK,
	input [3:0] Setting,
	input rst_n,
	output [3:0] Count

);

	wire [3:0] Count_next; 
	wire [3:0] carry;   
	wire [3:0] Q_bar;
	wire comparator;
	wire rst_internal;

   
	assign comparator = (Count == Setting) ? 1'b1 : 1'b0;

	assign rst_internal = rst_n & ~comparator;
	
	
OneBitFullAdder fa0 (Count[0], 1'b1, 1'b0, Count_next[0], carry[0]);
OneBitFullAdder fa1 (Count[1], 1'b0, carry[0], Count_next[1], carry[1]);
OneBitFullAdder fa2 (Count[2], 1'b0, carry[1], Count_next[2], carry[2]);
OneBitFullAdder fa3 (Count[3], 1'b0, carry[2], Count_next[3], carry[3]);

DTypeFF ff0 (CLK, rst_internal, Count_next[0], Count[0], Q_bar[0]);
DTypeFF ff1 (CLK, rst_internal, Count_next[1], Count[1], Q_bar[1]);
DTypeFF ff2 (CLK, rst_internal, Count_next[2], Count[2], Q_bar[2]);
DTypeFF ff3 (CLK, rst_internal, Count_next[3], Count[3], Q_bar[3]);

endmodule