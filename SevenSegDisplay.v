module SevenSeg (
	input  wire [3:0] bcd,
	output wire [6:0] seg
);
	wire A, B, C, D;
	wire nA, nB, nC, nD;

	assign A = bcd[3];
	assign B = bcd[2];
	assign C = bcd[1];
	assign D = bcd[0];

	not (nA, A);
	not (nB, B);
	not (nC, C);
	not (nD, D);

	wire h0_1, h0_2, h0_3, h0_4, h0_5, h0_6, h0_7, h0_8;
	and (h0_1, nA, nB, nC, nD);
	and (h0_2, nA, nB, C, nD);
	and (h0_3, nA, nB, C, D);
	and (h0_4, nA, B, nC, D);
	and (h0_5, nA, B, C, nD);
	and (h0_6, nA, B, C, D);
	and (h0_7, A, nB, nC, nD);
	and (h0_8, A, nB, nC, D);
	or (seg[0], h0_1, h0_2, h0_3, h0_4, h0_5, h0_6, h0_7, h0_8);

	wire h1_1, h1_2, h1_3, h1_4, h1_5, h1_6, h1_7, h1_8;
	and (h1_1, nA, nB, nC, nD);
	and (h1_2, nA, nB, nC, D);
	and (h1_3, nA, nB, C, nD);
	and (h1_4, nA, nB, C, D);
	and (h1_5, nA, B, nC, nD);
	and (h1_6, nA, B, C, D);
	and (h1_7, A, nB, nC, nD);
	and (h1_8, A, nB, nC, D);
	or (seg[1], h1_1, h1_2, h1_3, h1_4, h1_5, h1_6, h1_7, h1_8);

	wire h2_1, h2_2, h2_3, h2_4, h2_5, h2_6, h2_7, h2_8, h2_9;
	and (h2_1, nA, nB, nC, nD);
	and (h2_2, nA, nB, nC, D);
	and (h2_3, nA, nB, C, D);
	and (h2_4, nA, B, nC, nD);
	and (h2_5, nA, B, nC, D);
	and (h2_6, nA, B, C, nD);
	and (h2_7, nA, B, C, D);
	and (h2_8, A, nB, nC, nD);
	and (h2_9, A, nB, nC, D);
	or (seg[2], h2_1, h2_2, h2_3, h2_4, h2_5, h2_6, h2_7, h2_8, h2_9);

	wire h3_1, h3_2, h3_3, h3_4, h3_5, h3_6, h3_7;
	and (h3_1, nA, nB, nC, nD);
	and (h3_2, nA, nB, C, nD);
	and (h3_3, nA, nB, C, D);
	and (h3_4, nA, B, nC, D);
	and (h3_5, nA, B, C, nD);
	and (h3_6, A, nB, nC, nD);
	and (h3_7, A, nB, nC, D);
	or (seg[3], h3_1, h3_2, h3_3, h3_4, h3_5, h3_6, h3_7);

	wire h4_1, h4_2, h4_3, h4_4;
	and (h4_1, nA, nB, nC, nD);
	and (h4_2, nA, nB, C, nD);
	and (h4_3, nA, B, C, nD);
	and (h4_4, A, nB, nC, nD);
	or (seg[4], h4_1, h4_2, h4_3, h4_4);

	wire h5_1, h5_2, h5_3, h5_4, h5_5, h5_6;
	and (h5_1, nA, nB, nC, nD);
	and (h5_2, nA, B, nC, nD);
	and (h5_3, nA, B, nC, D);
	and (h5_4, nA, B, C, nD);
	and (h5_5, A, nB, nC, nD);
	and (h5_6, A, nB, nC, D);
	or (seg[5], h5_1, h5_2, h5_3, h5_4, h5_5, h5_6);

	wire h6_1, h6_2, h6_3, h6_4, h6_5, h6_6, h6_7;
	and (h6_1, nA, nB, C, nD);
	and (h6_2, nA, nB, C, D);
	and (h6_3, nA, B, nC, nD);
	and (h6_4, nA, B, nC, D);
	and (h6_5, nA, B, C, nD);
	and (h6_6, A, nB, nC, nD);
	and (h6_7, A, nB, nC, D);
	or (seg[6], h6_1, h6_2, h6_3, h6_4, h6_5, h6_6, h6_7);

endmodule

module SevenSegDisplay (
	input  wire [3:0] Count,
	output wire [6:0] SevenSegH,
	output wire [6:0] SevenSegL
);
	wire tens;
	wire [3:0] ones;
	wire [3:0] count_minus_10;
	wire [3:0] carry_sub;
	wire [3:0] tens_bcd;

	and (tens, Count[3], Count[1]);

	OneBitFullAdder sub0 (Count[0], 1'b1, 1'b1, count_minus_10[0], carry_sub[0]);
	OneBitFullAdder sub1 (Count[1], 1'b0, carry_sub[0], count_minus_10[1], carry_sub[1]);
	OneBitFullAdder sub2 (Count[2], 1'b1, carry_sub[1], count_minus_10[2], carry_sub[2]);
	OneBitFullAdder sub3 (Count[3], 1'b0, carry_sub[2], count_minus_10[3], carry_sub[3]);

	Mux2to1 mux0 (Count[0], count_minus_10[0], tens, ones[0]);
	Mux2to1 mux1 (Count[1], count_minus_10[1], tens, ones[1]);
	Mux2to1 mux2 (Count[2], count_minus_10[2], tens, ones[2]);
	Mux2to1 mux3 (Count[3], count_minus_10[3], tens, ones[3]);

	assign tens_bcd = {3'b000, tens};
	
	
	wire [6:0] seg_low_raw, seg_high_raw;
	SevenSeg seg_low (ones, seg_low_raw);
	SevenSeg seg_high (tens_bcd, seg_high_raw);
	
	assign SevenSegL = ~seg_low_raw;
	assign SevenSegH = ~seg_high_raw;

endmodule