module CoreLogic (
	
	input CLK,
	input CLK_sync,
	input rst_n,
	input SW0,
	input KEY1,
	output [5:0] ControlSignal

);
	wire [1:0] state;
	wire [1:0] state_bar;
	wire [1:0] state_next;
	wire [3:0] count;
	wire phase_done;
	wire rst_counter;
	wire is_amber;
	wire is_red_green;

	assign is_amber    = state[0];
	assign is_red_green = ~state[0];

	wire c10_w0, c10_w1, c10_w2;
	wire count_eq_10;
	not (c10_w0, count[0]);
	not (c10_w1, count[2]);
	and (c10_w2, count[3], count[1]);
	wire c10_all;
	and (c10_all, c10_w0, c10_w1, c10_w2);
	assign count_eq_10 = c10_all;

	wire c3_w0, c3_w1, c3_w2, c3_w3;
	wire count_eq_3;
	not (c3_w0, count[3]);
	not (c3_w1, count[2]);
	and (c3_w2, count[1], count[0]);
	and (c3_w3, c3_w0, c3_w1, c3_w2);
	assign count_eq_3 = c3_w3;
	//pedestrain mode
	wire is_green;
	wire not_SW0;
	wire key1_pressed;
	wire pedestrain_done;
	and  (is_green, state[1], ~state[0]);
	not  (key1_pressed, KEY1);
	and  (pedestrain_done, key1_pressed, is_green, not_SW0);

	wire done_if_redgreen, done_if_amber;
	and (done_if_redgreen, is_red_green, count_eq_10);
	and (done_if_amber, is_amber, count_eq_3);
	or  (phase_done, done_if_redgreen, done_if_amber, pedestrain_done);

	wire not_phase_done;
	wire rst_counter_normal;
	not (not_phase_done,   phase_done);
	not (not_SW0,  SW0);
	and (rst_counter_normal, rst_n, not_phase_done);
	and (rst_counter, rst_counter_normal, not_SW0);

	CounterUnit counter (CLK, 4'd10, rst_counter, count);

	wire carry_state;
	wire carry_state1;
	OneBitFullAdder fa_s0 (state[0], 1'b1, 1'b0,       state_next[0], carry_state);
	OneBitFullAdder fa_s1 (state[1], 1'b0, carry_state, state_next[1], carry_state1);

	// night mode
	wire state_clk;
	and (state_clk, phase_done, not_SW0);

	DTypeFF ff_state0 (state_clk, rst_n, state_next[0], state[0], state_bar[0]);
	DTypeFF ff_state1 (state_clk, rst_n, state_next[1], state[1], state_bar[1]);

	wire [3:0] count_inv;
	not (count_inv[0], count[0]);
	not (count_inv[1], count[1]);
	not (count_inv[2], count[2]);
	not (count_inv[3], count[3]);

	wire [3:0] countdown_10;
	wire [3:0] carry_10;
	OneBitFullAdder fa10_0 (1'b0, count_inv[0], 1'b1,        countdown_10[0], carry_10[0]);
	OneBitFullAdder fa10_1 (1'b1, count_inv[1], carry_10[0], countdown_10[1], carry_10[1]);
	OneBitFullAdder fa10_2 (1'b0, count_inv[2], carry_10[1], countdown_10[2], carry_10[2]);
	OneBitFullAdder fa10_3 (1'b1, count_inv[3], carry_10[2], countdown_10[3], carry_10[3]);

	wire [3:0] countdown_3;
	wire [3:0] carry_3;
	OneBitFullAdder fa3_0 (1'b1, count_inv[0], 1'b1,       countdown_3[0], carry_3[0]);
	OneBitFullAdder fa3_1 (1'b1, count_inv[1], carry_3[0],  countdown_3[1], carry_3[1]);
	OneBitFullAdder fa3_2 (1'b0, count_inv[2], carry_3[1],  countdown_3[2], carry_3[2]);
	OneBitFullAdder fa3_3 (1'b0, count_inv[3], carry_3[2],  countdown_3[3], carry_3[3]);

	wire [3:0] countdown;
	Mux2to1 mux_cd0 (countdown_10[0], countdown_3[0], is_amber, countdown[0]);
	Mux2to1 mux_cd1 (countdown_10[1], countdown_3[1], is_amber, countdown[1]);
	Mux2to1 mux_cd2 (countdown_10[2], countdown_3[2], is_amber, countdown[2]);
	Mux2to1 mux_cd3 (countdown_10[3], countdown_3[3], is_amber, countdown[3]);

	assign ControlSignal = {state, countdown};

endmodule