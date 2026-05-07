module ClockDivider (

	input CLK_50MHz, 
	input rst_n,
	//input wire CLK_sync,
	output CLK_1Hz,
	output CLK_blink
);
	wire [25:0] count;
	wire [25:0] count_bar;

	DTypeFF ff0 (CLK_50MHz, rst_n, count_bar[0], count[0], count_bar[0]);
	DTypeFF ff1 (count_bar[0], rst_n, count_bar[1], count[1], count_bar[1]);
	DTypeFF ff2 (count_bar[1], rst_n, count_bar[2], count[2], count_bar[2]);
	DTypeFF ff3 (count_bar[2], rst_n, count_bar[3], count[3], count_bar[3]);
	DTypeFF ff4 (count_bar[3], rst_n, count_bar[4], count[4], count_bar[4]);
	DTypeFF ff5 (count_bar[4], rst_n, count_bar[5], count[5], count_bar[5]);
	DTypeFF ff6 (count_bar[5], rst_n, count_bar[6], count[6], count_bar[6]);
	DTypeFF ff7 (count_bar[6], rst_n, count_bar[7], count[7], count_bar[7]);
	DTypeFF ff8 (count_bar[7], rst_n, count_bar[8], count[8], count_bar[8]);
	DTypeFF ff9 (count_bar[8], rst_n, count_bar[9], count[9], count_bar[9]);
	DTypeFF ff10 (count_bar[9], rst_n, count_bar[10], count[10], count_bar[10]);
	DTypeFF ff11 (count_bar[10], rst_n, count_bar[11], count[11], count_bar[11]);
	DTypeFF ff12 (count_bar[11], rst_n, count_bar[12], count[12], count_bar[12]);
	DTypeFF ff13 (count_bar[12], rst_n, count_bar[13], count[13], count_bar[13]);
	DTypeFF ff14 (count_bar[13], rst_n, count_bar[14], count[14], count_bar[14]);
	DTypeFF ff15 (count_bar[14], rst_n, count_bar[15], count[15], count_bar[15]);
	DTypeFF ff16 (count_bar[15], rst_n, count_bar[16], count[16], count_bar[16]);
	DTypeFF ff17 (count_bar[16], rst_n, count_bar[17], count[17], count_bar[17]);
	DTypeFF ff18 (count_bar[17], rst_n, count_bar[18], count[18], count_bar[18]);
	DTypeFF ff19 (count_bar[18], rst_n, count_bar[19], count[19], count_bar[19]);
	DTypeFF ff20 (count_bar[19], rst_n, count_bar[20], count[20], count_bar[20]);
	DTypeFF ff21 (count_bar[20], rst_n, count_bar[21], count[21], count_bar[21]);
	DTypeFF ff22 (count_bar[21], rst_n, count_bar[22], count[22], count_bar[22]);
	DTypeFF ff23 (count_bar[22], rst_n, count_bar[23], count[23], count_bar[23]);
	DTypeFF ff24 (count_bar[23], rst_n, count_bar[24], count[24], count_bar[24]);
	DTypeFF ff25 (count_bar[24], rst_n, count_bar[25], count[25], count_bar[25]);

	assign CLK_1Hz = count[25];
	assign CLK_blink = count[23];

endmodule