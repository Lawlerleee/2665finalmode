module DTypeFF (
	input CLK,
	input rst_n,
	input D,
	output reg Q,
	output wire Q_bar
);

	always @(posedge CLK or negedge rst_n) 
	begin
		if (!rst_n)
			Q <= 1'b0;
		else
		Q <= D;
	
	end
	
	assign Q_bar = ~Q;

endmodule