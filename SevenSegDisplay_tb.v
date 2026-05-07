`timescale 1 ns / 100 ps

module SevenSegDisplay_tb;

	reg [3:0] Count;
	wire [6:0] SevenSegH;
	wire [6:0] SevenSegL;

	SevenSegDisplay dut (Count, SevenSegH, SevenSegL);

	initial begin
        // test 0
		Count = 4'd0;
		#20
		$display("Count=0:  HexH=%b HexL=%b", SevenSegH, SevenSegL);

        // test 1
		Count = 4'd1;
		#20
		$display("Count=1:  HexH=%b HexL=%b", SevenSegH, SevenSegL);

        // test 5
		Count = 4'd5;
		#20
		$display("Count=5:  HexH=%b HexL=%b", SevenSegH, SevenSegL);

        // test 9
		Count = 4'd9;
		#20
		$display("Count=9:  HexH=%b HexL=%b", SevenSegH, SevenSegL);

        // test 10
		Count = 4'd10;
		#20
		$display("Count=10: HexH=%b HexL=%b", SevenSegH, SevenSegL);

		$stop;
	end

endmodule