`timescale 1 ns / 100 ps

module Decoder_tb;

	reg [5:0] ControlSignal;
	wire [3:0] Count;
	wire Green, Red, Amber;

	Decoder dut (ControlSignal, Count, Green, Red, Amber);

	initial begin
        // Red: state=00
		ControlSignal = 6'b000111; // 00_0111 = Red, countdoown 7
		#20
		$display("Red:   R=%b G=%b A=%b Count=%d (R=1,G=0,A=0,Count=7)", Red, Green, Amber, Count);

        // Amber1: state=01
		ControlSignal = 6'b010010; // 01_0010 = Amber, countdown 2
		#20
		$display("Amber: R=%b G=%b A=%b Count=%d (R=0,G=0,A=1,Count=2)", Red, Green, Amber, Count);

        // Green: state=10
		ControlSignal = 6'b100101; // 10_0101 = Green, countdown 5
		#20
		$display("Green: R=%b G=%b A=%b Count=%d (R=0,G=1,A=0,Count=5)", Red, Green, Amber, Count);

        // Amber2: state=11
		ControlSignal = 6'b110001; // 11_0001 = Amber, countdown 1
		#20
		$display("Amber: R=%b G=%b A=%b Count=%d (R=0,G=0,A=1,Count=1)", Red, Green, Amber, Count);

		$stop;
	end

endmodule