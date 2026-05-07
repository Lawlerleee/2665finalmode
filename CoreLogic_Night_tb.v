`timescale 1 ns / 100 ps

module CoreLogic_Night_tb;

	reg CLK;
	reg CLK_sync;
	reg rst_n;
	reg SW0;
	reg KEY1;
	wire [5:0] ControlSignal;

	initial CLK = 1'b0;

	always begin
		#10
		CLK <= ~CLK;
	end

	CoreLogic dut (CLK, CLK_sync, rst_n, SW0, KEY1, ControlSignal);
	
	initial begin
		rst_n = 1'b0;
		CLK_sync = 1'b0;
		SW0 = 1'b0;
		KEY1 = 1'b1;
		#20
      rst_n = 1'b1;

		#300
		$display("Before Night: ControlSignal=%b state=%b countdown=%d",
                  ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		SW0 = 1'b1;

		#200
		$display("Night Mode1: ControlSignal=%b state=%b countdown=%d",
					ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		#200
		$display("Night Mode2: ControlSignal=%b state=%b countdown=%d",
                ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		SW0 = 1'b0;

		#200
		$display("After Night: ControlSignal=%b state=%b countdown=%d",
					ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		$stop;

    end

endmodule