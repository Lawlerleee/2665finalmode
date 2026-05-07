`timescale 1 ns / 100 ps
module OneBitFullAdder_tb;

	reg a;
	reg b;
	reg c_in;
	
	wire sum;
	wire c_out;
	
	OneBitFullAdder dut(
	
		a,
		b,
		c_in,
		sum,
		c_out
	);
	
	initial begin
	
	c_in = 1'b0;
	a = 1'b0;
	b = 1'b0;
	#10;
	a = 1'b0;
	b = 1'b1;
	#10;
	a = 1'b1;
	b = 1'b0;
	#10;
	a = 1'b1;
	b = 1'b1;
	#10;
		
	c_in = 1'b1;
	a = 1'b0;
	b = 1'b0; 
	#10;
	a = 1'b0;
	b = 1'b1; 
	#10;
	a = 1'b1; 
	b = 1'b0; 
	#10;
	a = 1'b1; 
	b = 1'b1; 
	#10;
		
	$stop;
		
	end
endmodule