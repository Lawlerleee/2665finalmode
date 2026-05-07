`timescale 1 ns / 100 ps

module Decoder_tb;

	reg [5:0] ControlSignal;
	reg SW0;
	reg CLK_blink;
	wire [3:0] Count;
	wire Green, Red, Amber;
	
	Decoder dut (ControlSignal, SW0, CLK_blink, Count, Green, Red, Amber);
	initial CLK_blink = 1'b0;
	
	always begin
	#10
		CLK_blink <= ~CLK_blink;
	end
	
	initial begin
			SW0 = 1'b0;
// Red: state=00
		ControlSignal = 6'b000111; //Red
		#20
		$display("Red:   R=%b G=%b A=%b Count=%d (R=1,G=0,A=0,Count=7)", Red, Green, Amber, Count);

// Amber1: state=01
		ControlSignal = 6'b010010; //Amber
		#20
		$display("Amber: R=%b G=%b A=%b Count=%d (R=0,G=0,A=1,Count=2)", Red, Green, Amber, Count);

// Green: state=10
		ControlSignal = 6'b100101; //Green
		#20
		$display("Green: R=%b G=%b A=%b Count=%d (R=0,G=1,A=0,Count=5)", Red, Green, Amber, Count);

// Amber2: state=11
		ControlSignal = 6'b110001; // Amber
		#20
		$display("Amber: R=%b G=%b A=%b Count=%d (R=0,G=0,A=1,Count=1)", Red, Green, Amber, Count);

		
//night mode
		SW0 = 1'b1;

		ControlSignal = 6'b000111;// Red
		#20
		$display("Night 1: R=%b G=%b A=%b Count=%d (R=0,G=0,A=CLK_blink)", Red, Green, Amber, Count);

		#20
		$display("Night 2: R=%b G=%b A=%b Count=%d (R=0,G=0,A=CLK_blink)", Red, Green, Amber, Count);

		#20
		$display("Night 3: R=%b G=%b A=%b Count=%d (R=0,G=0,A=CLK_blink)", Red, Green, Amber, Count);
		
		$stop;
		
	end

endmodule