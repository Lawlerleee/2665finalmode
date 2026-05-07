`timescale 1 ns / 100 ps

module CoreLogic_tb;

	reg CLK;
	reg CLK_sync;
	reg rst_n;
	wire [5:0] ControlSignal;

	initial CLK = 1'b0;

	always begin
		#10;
		CLK <= ~CLK;
	end

	CoreLogic dut (CLK, CLK_sync, rst_n, ControlSignal);

	initial begin
		rst_n   = 1'b0;
		CLK_sync = 1'b0;
		#20
		rst_n = 1'b1;

        // 等待Red阶段
		#200
		$display("Red阶段:   ControlSignal=%b state=%b countdown=%d", 
               ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		#200
		$display("Red阶段:   ControlSignal=%b state=%b countdown=%d", 
					ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		#200
		$display("Red阶段:   ControlSignal=%b state=%b countdown=%d", 
					ControlSignal, ControlSignal[5:4], ControlSignal[3:0]);

		$stop;
	end

endmodule