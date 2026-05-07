module Decoder (

	input [5:0] ControlSignal,
	input SW0,
	input CLK_blink,
	output [3:0] Count,			//in binary format!
	output Green,
	output Red,
	output Amber
	
);

	wire s1, s0;
	assign s1 = ControlSignal[5];
	assign s0 = ControlSignal[4];

	assign Count = ControlSignal[3:0];

    // Red  = NOT s1 AND NOT s0 (00)
	wire not_s1, not_s0;
	wire not_SW0;
	wire Red_normal, Green_normal, Amber_normal;
	wire Amber_night, Amber_day;
	not (not_s1, s1);
	not (not_s0, s0);
	and (Red_normal, not_s1, not_s0);

    // Green = s1 AND NOT s0 (10)
	and (Green_normal, s1, not_s0);

    // Amber = s0 
	assign Amber_normal = s0;
	
	
	//night mode
	not (not_SW0, SW0);
	and (Red, Red_normal, not_SW0);
	and (Green, Green_normal, not_SW0);
	and (Amber_night, SW0, CLK_blink);
	and (Amber_day, Amber_normal, not_SW0);
	or (Amber, Amber_day, Amber_night);

endmodule