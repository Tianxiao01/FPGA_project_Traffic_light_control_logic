-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

-- DATE "03/26/2025 06:15:01"

-- 
-- Device: Altera 10M08SAE144C8G Package EQFP144
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	LogicalStep_Lab4_top IS
    PORT (
	clkin_50 : IN std_logic;
	rst_n : IN std_logic;
	pb_n : IN std_logic_vector(3 DOWNTO 0);
	sw : IN std_logic_vector(7 DOWNTO 0);
	leds : OUT std_logic_vector(7 DOWNTO 0);
	sm_clken_out : OUT std_logic;
	blink_sig_out : OUT std_logic;
	ns_a : OUT std_logic;
	ns_d : OUT std_logic;
	ns_g : OUT std_logic;
	ew_a : OUT std_logic;
	ew_d : OUT std_logic;
	ew_g : OUT std_logic;
	seg7_data : OUT std_logic_vector(6 DOWNTO 0);
	seg7_char1 : OUT std_logic;
	seg7_char2 : OUT std_logic
	);
END LogicalStep_Lab4_top;

ARCHITECTURE structure OF LogicalStep_Lab4_top IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clkin_50 : std_logic;
SIGNAL ww_rst_n : std_logic;
SIGNAL ww_pb_n : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_sw : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_leds : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_sm_clken_out : std_logic;
SIGNAL ww_blink_sig_out : std_logic;
SIGNAL ww_ns_a : std_logic;
SIGNAL ww_ns_d : std_logic;
SIGNAL ww_ns_g : std_logic;
SIGNAL ww_ew_a : std_logic;
SIGNAL ww_ew_d : std_logic;
SIGNAL ww_ew_g : std_logic;
SIGNAL ww_seg7_data : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_seg7_char1 : std_logic;
SIGNAL ww_seg7_char2 : std_logic;
SIGNAL \pb_n[2]~input_o\ : std_logic;
SIGNAL \pb_n[3]~input_o\ : std_logic;
SIGNAL \sw[0]~input_o\ : std_logic;
SIGNAL \sw[1]~input_o\ : std_logic;
SIGNAL \sw[2]~input_o\ : std_logic;
SIGNAL \sw[3]~input_o\ : std_logic;
SIGNAL \sw[4]~input_o\ : std_logic;
SIGNAL \sw[5]~input_o\ : std_logic;
SIGNAL \sw[6]~input_o\ : std_logic;
SIGNAL \sw[7]~input_o\ : std_logic;
SIGNAL \seg7_data[6]~output_o\ : std_logic;
SIGNAL \leds[0]~output_o\ : std_logic;
SIGNAL \leds[1]~output_o\ : std_logic;
SIGNAL \leds[2]~output_o\ : std_logic;
SIGNAL \leds[3]~output_o\ : std_logic;
SIGNAL \leds[4]~output_o\ : std_logic;
SIGNAL \leds[5]~output_o\ : std_logic;
SIGNAL \leds[6]~output_o\ : std_logic;
SIGNAL \leds[7]~output_o\ : std_logic;
SIGNAL \sm_clken_out~output_o\ : std_logic;
SIGNAL \blink_sig_out~output_o\ : std_logic;
SIGNAL \ns_a~output_o\ : std_logic;
SIGNAL \ns_d~output_o\ : std_logic;
SIGNAL \ns_g~output_o\ : std_logic;
SIGNAL \ew_a~output_o\ : std_logic;
SIGNAL \ew_d~output_o\ : std_logic;
SIGNAL \ew_g~output_o\ : std_logic;
SIGNAL \seg7_data[0]~output_o\ : std_logic;
SIGNAL \seg7_data[1]~output_o\ : std_logic;
SIGNAL \seg7_data[2]~output_o\ : std_logic;
SIGNAL \seg7_data[3]~output_o\ : std_logic;
SIGNAL \seg7_data[4]~output_o\ : std_logic;
SIGNAL \seg7_data[5]~output_o\ : std_logic;
SIGNAL \seg7_char1~output_o\ : std_logic;
SIGNAL \seg7_char2~output_o\ : std_logic;
SIGNAL \clkin_50~input_o\ : std_logic;
SIGNAL \INST5|clk_divider:counter[0]~1_combout\ : std_logic;
SIGNAL \rst_n~input_o\ : std_logic;
SIGNAL \INST0|rst_n_filtered~0_combout\ : std_logic;
SIGNAL \INST5|clk_divider:counter[0]~q\ : std_logic;
SIGNAL \INST5|clk_divider:counter[0]~2\ : std_logic;
SIGNAL \INST5|clk_divider:counter[1]~1_combout\ : std_logic;
SIGNAL \INST5|clk_divider:counter[1]~q\ : std_logic;
SIGNAL \INST5|clk_divider:counter[1]~2\ : std_logic;
SIGNAL \INST5|clk_divider:counter[2]~1_combout\ : std_logic;
SIGNAL \INST5|clk_divider:counter[2]~q\ : std_logic;
SIGNAL \INST5|clk_divider:counter[2]~2\ : std_logic;
SIGNAL \INST5|clk_divider:counter[3]~1_combout\ : std_logic;
SIGNAL \INST5|clk_divider:counter[3]~q\ : std_logic;
SIGNAL \INST5|clk_divider:counter[3]~2\ : std_logic;
SIGNAL \INST5|clk_divider:counter[4]~1_combout\ : std_logic;
SIGNAL \INST5|clk_divider:counter[4]~q\ : std_logic;
SIGNAL \INST5|clk_reg_extend~0_combout\ : std_logic;
SIGNAL \INST5|clk_reg_extend~1_combout\ : std_logic;
SIGNAL \INST8|current_state~35_combout\ : std_logic;
SIGNAL \INST5|sm_clken~combout\ : std_logic;
SIGNAL \pb_n[0]~input_o\ : std_logic;
SIGNAL \INST0|pb_n_filtered[0]~0_combout\ : std_logic;
SIGNAL \INST3|sreg~0_combout\ : std_logic;
SIGNAL \INST6|sreg~0_combout\ : std_logic;
SIGNAL \INST6|sreg~q\ : std_logic;
SIGNAL \pb_n[1]~input_o\ : std_logic;
SIGNAL \INST0|pb_n_filtered[1]~1_combout\ : std_logic;
SIGNAL \INST4|sreg~0_combout\ : std_logic;
SIGNAL \INST7|sreg~0_combout\ : std_logic;
SIGNAL \INST7|sreg~q\ : std_logic;
SIGNAL \INST8|current_state~34_combout\ : std_logic;
SIGNAL \INST8|current_state~57_combout\ : std_logic;
SIGNAL \INST8|current_state.S15~q\ : std_logic;
SIGNAL \INST8|current_state~51_combout\ : std_logic;
SIGNAL \INST8|current_state.S0~q\ : std_logic;
SIGNAL \INST8|current_state~53_combout\ : std_logic;
SIGNAL \INST8|current_state.S1~q\ : std_logic;
SIGNAL \INST8|current_state~36_combout\ : std_logic;
SIGNAL \INST8|current_state.S2~q\ : std_logic;
SIGNAL \INST8|current_state~37_combout\ : std_logic;
SIGNAL \INST8|current_state.S3~q\ : std_logic;
SIGNAL \INST8|current_state~38_combout\ : std_logic;
SIGNAL \INST8|current_state.S4~q\ : std_logic;
SIGNAL \INST8|current_state~39_combout\ : std_logic;
SIGNAL \INST8|current_state.S5~q\ : std_logic;
SIGNAL \INST8|current_state~45_combout\ : std_logic;
SIGNAL \INST8|current_state~46_combout\ : std_logic;
SIGNAL \INST8|current_state~47_combout\ : std_logic;
SIGNAL \INST8|current_state.S6~q\ : std_logic;
SIGNAL \INST8|current_state~56_combout\ : std_logic;
SIGNAL \INST8|current_state.S7~q\ : std_logic;
SIGNAL \INST8|current_state~52_combout\ : std_logic;
SIGNAL \INST8|current_state.S8~q\ : std_logic;
SIGNAL \INST8|current_state~54_combout\ : std_logic;
SIGNAL \INST8|current_state~55_combout\ : std_logic;
SIGNAL \INST8|current_state.S9~q\ : std_logic;
SIGNAL \INST8|current_state~40_combout\ : std_logic;
SIGNAL \INST8|current_state~41_combout\ : std_logic;
SIGNAL \INST8|current_state.S10~q\ : std_logic;
SIGNAL \INST8|current_state~42_combout\ : std_logic;
SIGNAL \INST8|current_state.S11~q\ : std_logic;
SIGNAL \INST8|current_state~43_combout\ : std_logic;
SIGNAL \INST8|current_state.S12~q\ : std_logic;
SIGNAL \INST8|current_state~44_combout\ : std_logic;
SIGNAL \INST8|current_state.S13~q\ : std_logic;
SIGNAL \INST8|current_state~48_combout\ : std_logic;
SIGNAL \INST8|current_state~49_combout\ : std_logic;
SIGNAL \INST8|current_state~50_combout\ : std_logic;
SIGNAL \INST8|current_state.S14~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[0]~0_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[0]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[1]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[1]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[1]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[2]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[2]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[2]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[3]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[3]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[3]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[4]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[4]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[4]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[5]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[5]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[5]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[6]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[6]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[6]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[7]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[7]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[7]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[8]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[8]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[8]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[9]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[9]~q\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[9]~2\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[10]~1_combout\ : std_logic;
SIGNAL \INST10|clk_proc:COUNT[10]~q\ : std_logic;
SIGNAL \INST8|output_ns[2]~0_combout\ : std_logic;
SIGNAL \INST10|DOUT_TEMP[6]~0_combout\ : std_logic;
SIGNAL \INST8|WideOr8~combout\ : std_logic;
SIGNAL \INST8|WideOr9~0_combout\ : std_logic;
SIGNAL \INST8|WideOr7~0_combout\ : std_logic;
SIGNAL \INST8|WideOr6~0_combout\ : std_logic;
SIGNAL \INST8|WideOr7~combout\ : std_logic;
SIGNAL \INST8|WideOr6~1_combout\ : std_logic;
SIGNAL \INST8|WideOr6~combout\ : std_logic;
SIGNAL \INST8|WideOr5~0_combout\ : std_logic;
SIGNAL \INST8|WideOr3~0_combout\ : std_logic;
SIGNAL \INST8|WideOr5~combout\ : std_logic;
SIGNAL \INST8|WideOr3~combout\ : std_logic;
SIGNAL \INST5|blink_sig~0_combout\ : std_logic;
SIGNAL \INST5|blink_sig~q\ : std_logic;
SIGNAL \INST10|DOUT[3]~0_combout\ : std_logic;
SIGNAL \INST9|dig1_ac[3]~0_combout\ : std_logic;
SIGNAL \INST9|dig2_ac[3]~0_combout\ : std_logic;
SIGNAL \INST8|WideOr3~1_combout\ : std_logic;
SIGNAL \INST10|DOUT[0]~1_combout\ : std_logic;
SIGNAL \INST10|DOUT[3]~2_combout\ : std_logic;
SIGNAL \INST10|DOUT[3]~3_combout\ : std_logic;
SIGNAL \INST8|output_ew\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \INST3|sreg\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \INST4|sreg\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \INST0|sreg4\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \INST5|clk_reg_extend\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \INST2|sreg\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \INST0|sreg0\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \INST0|sreg1\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \INST8|ALT_INV_WideOr3~combout\ : std_logic;
SIGNAL \INST8|ALT_INV_output_ns[2]~0_combout\ : std_logic;
SIGNAL \INST8|ALT_INV_WideOr5~combout\ : std_logic;
SIGNAL \INST8|ALT_INV_WideOr6~combout\ : std_logic;
SIGNAL \INST8|ALT_INV_WideOr7~combout\ : std_logic;
SIGNAL \INST10|ALT_INV_clk_proc:COUNT[10]~q\ : std_logic;

BEGIN

ww_clkin_50 <= clkin_50;
ww_rst_n <= rst_n;
ww_pb_n <= pb_n;
ww_sw <= sw;
leds <= ww_leds;
sm_clken_out <= ww_sm_clken_out;
blink_sig_out <= ww_blink_sig_out;
ns_a <= ww_ns_a;
ns_d <= ww_ns_d;
ns_g <= ww_ns_g;
ew_a <= ww_ew_a;
ew_d <= ww_ew_d;
ew_g <= ww_ew_g;
seg7_data <= ww_seg7_data;
seg7_char1 <= ww_seg7_char1;
seg7_char2 <= ww_seg7_char2;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\INST8|ALT_INV_WideOr3~combout\ <= NOT \INST8|WideOr3~combout\;
\INST8|ALT_INV_output_ns[2]~0_combout\ <= NOT \INST8|output_ns[2]~0_combout\;
\INST8|ALT_INV_WideOr5~combout\ <= NOT \INST8|WideOr5~combout\;
\INST8|ALT_INV_WideOr6~combout\ <= NOT \INST8|WideOr6~combout\;
\INST8|ALT_INV_WideOr7~combout\ <= NOT \INST8|WideOr7~combout\;
\INST10|ALT_INV_clk_proc:COUNT[10]~q\ <= NOT \INST10|clk_proc:COUNT[10]~q\;

\seg7_data[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "true")
-- pragma translate_on
PORT MAP (
	i => \INST10|DOUT_TEMP[6]~0_combout\,
	devoe => ww_devoe,
	o => \seg7_data[6]~output_o\);

\leds[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|WideOr8~combout\,
	devoe => ww_devoe,
	o => \leds[0]~output_o\);

\leds[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST6|sreg~q\,
	devoe => ww_devoe,
	o => \leds[1]~output_o\);

\leds[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|WideOr9~0_combout\,
	devoe => ww_devoe,
	o => \leds[2]~output_o\);

\leds[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST7|sreg~q\,
	devoe => ww_devoe,
	o => \leds[3]~output_o\);

\leds[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|ALT_INV_WideOr7~combout\,
	devoe => ww_devoe,
	o => \leds[4]~output_o\);

\leds[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|ALT_INV_WideOr6~combout\,
	devoe => ww_devoe,
	o => \leds[5]~output_o\);

\leds[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|ALT_INV_WideOr5~combout\,
	devoe => ww_devoe,
	o => \leds[6]~output_o\);

\leds[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|ALT_INV_WideOr3~combout\,
	devoe => ww_devoe,
	o => \leds[7]~output_o\);

\sm_clken_out~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST5|sm_clken~combout\,
	devoe => ww_devoe,
	o => \sm_clken_out~output_o\);

\blink_sig_out~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST5|blink_sig~q\,
	devoe => ww_devoe,
	o => \blink_sig_out~output_o\);

\ns_a~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|ALT_INV_WideOr3~combout\,
	devoe => ww_devoe,
	o => \ns_a~output_o\);

\ns_d~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|ALT_INV_output_ns[2]~0_combout\,
	devoe => ww_devoe,
	o => \ns_d~output_o\);

\ns_g~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST9|dig1_ac[3]~0_combout\,
	devoe => ww_devoe,
	o => \ns_g~output_o\);

\ew_a~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|WideOr3~combout\,
	devoe => ww_devoe,
	o => \ew_a~output_o\);

\ew_d~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST8|output_ew\(2),
	devoe => ww_devoe,
	o => \ew_d~output_o\);

\ew_g~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST9|dig2_ac[3]~0_combout\,
	devoe => ww_devoe,
	o => \ew_g~output_o\);

\seg7_data[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST10|DOUT[0]~1_combout\,
	devoe => ww_devoe,
	o => \seg7_data[0]~output_o\);

\seg7_data[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \seg7_data[1]~output_o\);

\seg7_data[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \seg7_data[2]~output_o\);

\seg7_data[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST10|DOUT[3]~3_combout\,
	devoe => ww_devoe,
	o => \seg7_data[3]~output_o\);

\seg7_data[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \seg7_data[4]~output_o\);

\seg7_data[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \seg7_data[5]~output_o\);

\seg7_char1~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST10|ALT_INV_clk_proc:COUNT[10]~q\,
	devoe => ww_devoe,
	o => \seg7_char1~output_o\);

\seg7_char2~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \INST10|clk_proc:COUNT[10]~q\,
	devoe => ww_devoe,
	o => \seg7_char2~output_o\);

\clkin_50~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clkin_50,
	o => \clkin_50~input_o\);

\INST5|clk_divider:counter[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_divider:counter[0]~1_combout\ = \INST5|clk_divider:counter[0]~q\ $ (VCC)
-- \INST5|clk_divider:counter[0]~2\ = CARRY(\INST5|clk_divider:counter[0]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[0]~q\,
	datad => VCC,
	combout => \INST5|clk_divider:counter[0]~1_combout\,
	cout => \INST5|clk_divider:counter[0]~2\);

\rst_n~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst_n,
	o => \rst_n~input_o\);

\INST0|sreg4[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \rst_n~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg4\(0));

\INST0|sreg4[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg4\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg4\(1));

\INST0|sreg4[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg4\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg4\(2));

\INST0|sreg4[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg4\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg4\(3));

\INST0|rst_n_filtered~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST0|rst_n_filtered~0_combout\ = (!\INST0|sreg4\(1) & (!\INST0|sreg4\(2) & !\INST0|sreg4\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST0|sreg4\(1),
	datab => \INST0|sreg4\(2),
	datac => \INST0|sreg4\(3),
	combout => \INST0|rst_n_filtered~0_combout\);

\INST2|sreg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|rst_n_filtered~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST2|sreg\(0));

\INST2|sreg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST2|sreg\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST2|sreg\(1));

\INST5|clk_divider:counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_divider:counter[0]~1_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_divider:counter[0]~q\);

\INST5|clk_divider:counter[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_divider:counter[1]~1_combout\ = (\INST5|clk_divider:counter[1]~q\ & (!\INST5|clk_divider:counter[0]~2\)) # (!\INST5|clk_divider:counter[1]~q\ & ((\INST5|clk_divider:counter[0]~2\) # (GND)))
-- \INST5|clk_divider:counter[1]~2\ = CARRY((!\INST5|clk_divider:counter[0]~2\) # (!\INST5|clk_divider:counter[1]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[1]~q\,
	datad => VCC,
	cin => \INST5|clk_divider:counter[0]~2\,
	combout => \INST5|clk_divider:counter[1]~1_combout\,
	cout => \INST5|clk_divider:counter[1]~2\);

\INST5|clk_divider:counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_divider:counter[1]~1_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_divider:counter[1]~q\);

\INST5|clk_divider:counter[2]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_divider:counter[2]~1_combout\ = (\INST5|clk_divider:counter[2]~q\ & (\INST5|clk_divider:counter[1]~2\ $ (GND))) # (!\INST5|clk_divider:counter[2]~q\ & (!\INST5|clk_divider:counter[1]~2\ & VCC))
-- \INST5|clk_divider:counter[2]~2\ = CARRY((\INST5|clk_divider:counter[2]~q\ & !\INST5|clk_divider:counter[1]~2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[2]~q\,
	datad => VCC,
	cin => \INST5|clk_divider:counter[1]~2\,
	combout => \INST5|clk_divider:counter[2]~1_combout\,
	cout => \INST5|clk_divider:counter[2]~2\);

\INST5|clk_divider:counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_divider:counter[2]~1_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_divider:counter[2]~q\);

\INST5|clk_divider:counter[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_divider:counter[3]~1_combout\ = (\INST5|clk_divider:counter[3]~q\ & (!\INST5|clk_divider:counter[2]~2\)) # (!\INST5|clk_divider:counter[3]~q\ & ((\INST5|clk_divider:counter[2]~2\) # (GND)))
-- \INST5|clk_divider:counter[3]~2\ = CARRY((!\INST5|clk_divider:counter[2]~2\) # (!\INST5|clk_divider:counter[3]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[3]~q\,
	datad => VCC,
	cin => \INST5|clk_divider:counter[2]~2\,
	combout => \INST5|clk_divider:counter[3]~1_combout\,
	cout => \INST5|clk_divider:counter[3]~2\);

\INST5|clk_divider:counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_divider:counter[3]~1_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_divider:counter[3]~q\);

\INST5|clk_divider:counter[4]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_divider:counter[4]~1_combout\ = \INST5|clk_divider:counter[4]~q\ $ (!\INST5|clk_divider:counter[3]~2\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[4]~q\,
	cin => \INST5|clk_divider:counter[3]~2\,
	combout => \INST5|clk_divider:counter[4]~1_combout\);

\INST5|clk_divider:counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_divider:counter[4]~1_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_divider:counter[4]~q\);

\INST5|clk_reg_extend~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_reg_extend~0_combout\ = (\INST5|clk_divider:counter[4]~q\ & !\INST2|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[4]~q\,
	datad => \INST2|sreg\(1),
	combout => \INST5|clk_reg_extend~0_combout\);

\INST5|clk_reg_extend[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_reg_extend~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_reg_extend\(0));

\INST5|clk_reg_extend~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|clk_reg_extend~1_combout\ = (\INST5|clk_reg_extend\(0) & !\INST2|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_reg_extend\(0),
	datad => \INST2|sreg\(1),
	combout => \INST5|clk_reg_extend~1_combout\);

\INST5|clk_reg_extend[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|clk_reg_extend~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|clk_reg_extend\(1));

\INST8|current_state~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~35_combout\ = (!\INST2|sreg\(1) & ((\INST5|clk_reg_extend\(1)) # (!\INST5|clk_reg_extend\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_reg_extend\(1),
	datac => \INST5|clk_reg_extend\(0),
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~35_combout\);

\INST5|sm_clken\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|sm_clken~combout\ = (\INST5|clk_reg_extend\(0) & !\INST5|clk_reg_extend\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_reg_extend\(0),
	datad => \INST5|clk_reg_extend\(1),
	combout => \INST5|sm_clken~combout\);

\pb_n[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_pb_n(0),
	o => \pb_n[0]~input_o\);

\INST0|sreg0[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \pb_n[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg0\(0));

\INST0|sreg0[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg0\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg0\(1));

\INST0|sreg0[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg0\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg0\(2));

\INST0|sreg0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg0\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg0\(3));

\INST0|pb_n_filtered[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST0|pb_n_filtered[0]~0_combout\ = (!\INST0|sreg0\(1) & (!\INST0|sreg0\(2) & !\INST0|sreg0\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST0|sreg0\(1),
	datab => \INST0|sreg0\(2),
	datac => \INST0|sreg0\(3),
	combout => \INST0|pb_n_filtered[0]~0_combout\);

\INST3|sreg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|pb_n_filtered[0]~0_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST3|sreg\(0));

\INST3|sreg~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST3|sreg~0_combout\ = (\INST3|sreg\(0) & !\INST2|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST3|sreg\(0),
	datad => \INST2|sreg\(1),
	combout => \INST3|sreg~0_combout\);

\INST3|sreg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST3|sreg~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST3|sreg\(1));

\INST6|sreg~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST6|sreg~0_combout\ = (\INST6|sreg~q\) # (\INST3|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST6|sreg~q\,
	datab => \INST3|sreg\(1),
	combout => \INST6|sreg~0_combout\);

\INST6|sreg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST6|sreg~0_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST6|sreg~q\);

\pb_n[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_pb_n(1),
	o => \pb_n[1]~input_o\);

\INST0|sreg1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \pb_n[1]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg1\(0));

\INST0|sreg1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg1\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg1\(1));

\INST0|sreg1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg1\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg1\(2));

\INST0|sreg1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|sreg1\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST0|sreg1\(3));

\INST0|pb_n_filtered[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST0|pb_n_filtered[1]~1_combout\ = (!\INST0|sreg1\(1) & (!\INST0|sreg1\(2) & !\INST0|sreg1\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST0|sreg1\(1),
	datab => \INST0|sreg1\(2),
	datac => \INST0|sreg1\(3),
	combout => \INST0|pb_n_filtered[1]~1_combout\);

\INST4|sreg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST0|pb_n_filtered[1]~1_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST4|sreg\(0));

\INST4|sreg~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST4|sreg~0_combout\ = (\INST4|sreg\(0) & !\INST2|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST4|sreg\(0),
	datad => \INST2|sreg\(1),
	combout => \INST4|sreg~0_combout\);

\INST4|sreg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST4|sreg~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST4|sreg\(1));

\INST7|sreg~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST7|sreg~0_combout\ = (\INST7|sreg~q\) # (\INST4|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST7|sreg~q\,
	datab => \INST4|sreg\(1),
	combout => \INST7|sreg~0_combout\);

\INST7|sreg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST7|sreg~0_combout\,
	sclr => \INST2|sreg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST7|sreg~q\);

\INST8|current_state~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~34_combout\ = (\INST5|sm_clken~combout\ & (!\INST2|sreg\(1) & ((\INST6|sreg~q\) # (!\INST7|sreg~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|sm_clken~combout\,
	datab => \INST6|sreg~q\,
	datac => \INST7|sreg~q\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~34_combout\);

\INST8|current_state~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~57_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S14~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S15~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S14~q\,
	datab => \INST8|current_state.S15~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~57_combout\);

\INST8|current_state.S15\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S15~q\);

\INST8|current_state~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~51_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (!\INST8|current_state.S15~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S0~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST2|sreg\(1),
	datab => \INST8|current_state.S15~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST8|current_state.S0~q\,
	combout => \INST8|current_state~51_combout\);

\INST8|current_state.S0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~51_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S0~q\);

\INST8|current_state~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~53_combout\ = (\INST8|current_state.S1~q\ & ((\INST8|current_state~35_combout\) # ((\INST8|current_state~34_combout\ & !\INST8|current_state.S0~q\)))) # (!\INST8|current_state.S1~q\ & (((\INST8|current_state~34_combout\ & 
-- !\INST8|current_state.S0~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S1~q\,
	datab => \INST8|current_state~35_combout\,
	datac => \INST8|current_state~34_combout\,
	datad => \INST8|current_state.S0~q\,
	combout => \INST8|current_state~53_combout\);

\INST8|current_state.S1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~53_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S1~q\);

\INST8|current_state~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~36_combout\ = (\INST8|current_state.S2~q\ & ((\INST8|current_state~35_combout\) # ((\INST8|current_state.S1~q\ & \INST8|current_state~34_combout\)))) # (!\INST8|current_state.S2~q\ & (\INST8|current_state.S1~q\ & 
-- (\INST8|current_state~34_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S2~q\,
	datab => \INST8|current_state.S1~q\,
	datac => \INST8|current_state~34_combout\,
	datad => \INST8|current_state~35_combout\,
	combout => \INST8|current_state~36_combout\);

\INST8|current_state.S2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S2~q\);

\INST8|current_state~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~37_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S2~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S3~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S2~q\,
	datab => \INST8|current_state.S3~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~37_combout\);

\INST8|current_state.S3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S3~q\);

\INST8|current_state~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~38_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S3~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S4~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S3~q\,
	datab => \INST8|current_state.S4~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~38_combout\);

\INST8|current_state.S4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S4~q\);

\INST8|current_state~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~39_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S4~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S5~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S4~q\,
	datab => \INST8|current_state.S5~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~39_combout\);

\INST8|current_state.S5\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S5~q\);

\INST8|current_state~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~45_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S5~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S6~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S5~q\,
	datab => \INST8|current_state.S6~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~45_combout\);

\INST8|current_state~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~46_combout\ = (\INST7|sreg~q\ & (!\INST6|sreg~q\ & ((\INST8|current_state.S1~q\) # (!\INST8|current_state.S0~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST7|sreg~q\,
	datab => \INST8|current_state.S1~q\,
	datac => \INST8|current_state.S0~q\,
	datad => \INST6|sreg~q\,
	combout => \INST8|current_state~46_combout\);

\INST8|current_state~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~47_combout\ = (\INST8|current_state~45_combout\) # ((\INST5|sm_clken~combout\ & (\INST8|current_state~46_combout\ & !\INST2|sreg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state~45_combout\,
	datab => \INST5|sm_clken~combout\,
	datac => \INST8|current_state~46_combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~47_combout\);

\INST8|current_state.S6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S6~q\);

\INST8|current_state~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~56_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S6~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S7~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S6~q\,
	datab => \INST8|current_state.S7~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~56_combout\);

\INST8|current_state.S7\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~56_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S7~q\);

\INST8|current_state~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~52_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S7~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S8~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S7~q\,
	datab => \INST8|current_state.S8~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~52_combout\);

\INST8|current_state.S8\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S8~q\);

\INST8|current_state~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~54_combout\ = (\INST8|current_state.S8~q\ & (!\INST2|sreg\(1) & ((\INST7|sreg~q\) # (!\INST6|sreg~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S8~q\,
	datab => \INST7|sreg~q\,
	datac => \INST6|sreg~q\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~54_combout\);

\INST8|current_state~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~55_combout\ = (\INST8|current_state.S9~q\ & ((\INST8|current_state~35_combout\) # ((\INST5|sm_clken~combout\ & \INST8|current_state~54_combout\)))) # (!\INST8|current_state.S9~q\ & (((\INST5|sm_clken~combout\ & 
-- \INST8|current_state~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S9~q\,
	datab => \INST8|current_state~35_combout\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST8|current_state~54_combout\,
	combout => \INST8|current_state~55_combout\);

\INST8|current_state.S9\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~55_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S9~q\);

\INST8|current_state~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~40_combout\ = (\INST8|current_state.S9~q\ & (!\INST2|sreg\(1) & ((\INST7|sreg~q\) # (!\INST6|sreg~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S9~q\,
	datab => \INST7|sreg~q\,
	datac => \INST6|sreg~q\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~40_combout\);

\INST8|current_state~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~41_combout\ = (\INST8|current_state.S10~q\ & ((\INST8|current_state~35_combout\) # ((\INST5|sm_clken~combout\ & \INST8|current_state~40_combout\)))) # (!\INST8|current_state.S10~q\ & (((\INST5|sm_clken~combout\ & 
-- \INST8|current_state~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S10~q\,
	datab => \INST8|current_state~35_combout\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST8|current_state~40_combout\,
	combout => \INST8|current_state~41_combout\);

\INST8|current_state.S10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S10~q\);

\INST8|current_state~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~42_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S10~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S11~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S10~q\,
	datab => \INST8|current_state.S11~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~42_combout\);

\INST8|current_state.S11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~42_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S11~q\);

\INST8|current_state~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~43_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S11~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S12~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S11~q\,
	datab => \INST8|current_state.S12~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~43_combout\);

\INST8|current_state.S12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~43_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S12~q\);

\INST8|current_state~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~44_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S12~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S13~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S12~q\,
	datab => \INST8|current_state.S13~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~44_combout\);

\INST8|current_state.S13\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~44_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S13~q\);

\INST8|current_state~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~48_combout\ = (!\INST2|sreg\(1) & ((\INST5|sm_clken~combout\ & (\INST8|current_state.S13~q\)) # (!\INST5|sm_clken~combout\ & ((\INST8|current_state.S14~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S13~q\,
	datab => \INST8|current_state.S14~q\,
	datac => \INST5|sm_clken~combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~48_combout\);

\INST8|current_state~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~49_combout\ = (\INST6|sreg~q\ & (!\INST7|sreg~q\ & ((\INST8|current_state.S8~q\) # (\INST8|current_state.S9~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST6|sreg~q\,
	datab => \INST8|current_state.S8~q\,
	datac => \INST8|current_state.S9~q\,
	datad => \INST7|sreg~q\,
	combout => \INST8|current_state~49_combout\);

\INST8|current_state~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|current_state~50_combout\ = (\INST8|current_state~48_combout\) # ((\INST5|sm_clken~combout\ & (\INST8|current_state~49_combout\ & !\INST2|sreg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state~48_combout\,
	datab => \INST5|sm_clken~combout\,
	datac => \INST8|current_state~49_combout\,
	datad => \INST2|sreg\(1),
	combout => \INST8|current_state~50_combout\);

\INST8|current_state.S14\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST8|current_state~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST8|current_state.S14~q\);

\INST10|clk_proc:COUNT[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[0]~0_combout\ = !\INST10|clk_proc:COUNT[0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[0]~q\,
	combout => \INST10|clk_proc:COUNT[0]~0_combout\);

\INST10|clk_proc:COUNT[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[0]~q\);

\INST10|clk_proc:COUNT[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[1]~1_combout\ = (\INST10|clk_proc:COUNT[1]~q\ & (\INST10|clk_proc:COUNT[0]~q\ $ (VCC))) # (!\INST10|clk_proc:COUNT[1]~q\ & (\INST10|clk_proc:COUNT[0]~q\ & VCC))
-- \INST10|clk_proc:COUNT[1]~2\ = CARRY((\INST10|clk_proc:COUNT[1]~q\ & \INST10|clk_proc:COUNT[0]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[1]~q\,
	datab => \INST10|clk_proc:COUNT[0]~q\,
	datad => VCC,
	combout => \INST10|clk_proc:COUNT[1]~1_combout\,
	cout => \INST10|clk_proc:COUNT[1]~2\);

\INST10|clk_proc:COUNT[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[1]~q\);

\INST10|clk_proc:COUNT[2]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[2]~1_combout\ = (\INST10|clk_proc:COUNT[2]~q\ & (!\INST10|clk_proc:COUNT[1]~2\)) # (!\INST10|clk_proc:COUNT[2]~q\ & ((\INST10|clk_proc:COUNT[1]~2\) # (GND)))
-- \INST10|clk_proc:COUNT[2]~2\ = CARRY((!\INST10|clk_proc:COUNT[1]~2\) # (!\INST10|clk_proc:COUNT[2]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[2]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[1]~2\,
	combout => \INST10|clk_proc:COUNT[2]~1_combout\,
	cout => \INST10|clk_proc:COUNT[2]~2\);

\INST10|clk_proc:COUNT[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[2]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[2]~q\);

\INST10|clk_proc:COUNT[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[3]~1_combout\ = (\INST10|clk_proc:COUNT[3]~q\ & (\INST10|clk_proc:COUNT[2]~2\ $ (GND))) # (!\INST10|clk_proc:COUNT[3]~q\ & (!\INST10|clk_proc:COUNT[2]~2\ & VCC))
-- \INST10|clk_proc:COUNT[3]~2\ = CARRY((\INST10|clk_proc:COUNT[3]~q\ & !\INST10|clk_proc:COUNT[2]~2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[3]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[2]~2\,
	combout => \INST10|clk_proc:COUNT[3]~1_combout\,
	cout => \INST10|clk_proc:COUNT[3]~2\);

\INST10|clk_proc:COUNT[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[3]~q\);

\INST10|clk_proc:COUNT[4]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[4]~1_combout\ = (\INST10|clk_proc:COUNT[4]~q\ & (!\INST10|clk_proc:COUNT[3]~2\)) # (!\INST10|clk_proc:COUNT[4]~q\ & ((\INST10|clk_proc:COUNT[3]~2\) # (GND)))
-- \INST10|clk_proc:COUNT[4]~2\ = CARRY((!\INST10|clk_proc:COUNT[3]~2\) # (!\INST10|clk_proc:COUNT[4]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[4]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[3]~2\,
	combout => \INST10|clk_proc:COUNT[4]~1_combout\,
	cout => \INST10|clk_proc:COUNT[4]~2\);

\INST10|clk_proc:COUNT[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[4]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[4]~q\);

\INST10|clk_proc:COUNT[5]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[5]~1_combout\ = (\INST10|clk_proc:COUNT[5]~q\ & (\INST10|clk_proc:COUNT[4]~2\ $ (GND))) # (!\INST10|clk_proc:COUNT[5]~q\ & (!\INST10|clk_proc:COUNT[4]~2\ & VCC))
-- \INST10|clk_proc:COUNT[5]~2\ = CARRY((\INST10|clk_proc:COUNT[5]~q\ & !\INST10|clk_proc:COUNT[4]~2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[5]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[4]~2\,
	combout => \INST10|clk_proc:COUNT[5]~1_combout\,
	cout => \INST10|clk_proc:COUNT[5]~2\);

\INST10|clk_proc:COUNT[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[5]~q\);

\INST10|clk_proc:COUNT[6]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[6]~1_combout\ = (\INST10|clk_proc:COUNT[6]~q\ & (!\INST10|clk_proc:COUNT[5]~2\)) # (!\INST10|clk_proc:COUNT[6]~q\ & ((\INST10|clk_proc:COUNT[5]~2\) # (GND)))
-- \INST10|clk_proc:COUNT[6]~2\ = CARRY((!\INST10|clk_proc:COUNT[5]~2\) # (!\INST10|clk_proc:COUNT[6]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[6]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[5]~2\,
	combout => \INST10|clk_proc:COUNT[6]~1_combout\,
	cout => \INST10|clk_proc:COUNT[6]~2\);

\INST10|clk_proc:COUNT[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[6]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[6]~q\);

\INST10|clk_proc:COUNT[7]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[7]~1_combout\ = (\INST10|clk_proc:COUNT[7]~q\ & (\INST10|clk_proc:COUNT[6]~2\ $ (GND))) # (!\INST10|clk_proc:COUNT[7]~q\ & (!\INST10|clk_proc:COUNT[6]~2\ & VCC))
-- \INST10|clk_proc:COUNT[7]~2\ = CARRY((\INST10|clk_proc:COUNT[7]~q\ & !\INST10|clk_proc:COUNT[6]~2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[7]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[6]~2\,
	combout => \INST10|clk_proc:COUNT[7]~1_combout\,
	cout => \INST10|clk_proc:COUNT[7]~2\);

\INST10|clk_proc:COUNT[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[7]~q\);

\INST10|clk_proc:COUNT[8]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[8]~1_combout\ = (\INST10|clk_proc:COUNT[8]~q\ & (!\INST10|clk_proc:COUNT[7]~2\)) # (!\INST10|clk_proc:COUNT[8]~q\ & ((\INST10|clk_proc:COUNT[7]~2\) # (GND)))
-- \INST10|clk_proc:COUNT[8]~2\ = CARRY((!\INST10|clk_proc:COUNT[7]~2\) # (!\INST10|clk_proc:COUNT[8]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[8]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[7]~2\,
	combout => \INST10|clk_proc:COUNT[8]~1_combout\,
	cout => \INST10|clk_proc:COUNT[8]~2\);

\INST10|clk_proc:COUNT[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[8]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[8]~q\);

\INST10|clk_proc:COUNT[9]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[9]~1_combout\ = (\INST10|clk_proc:COUNT[9]~q\ & (\INST10|clk_proc:COUNT[8]~2\ $ (GND))) # (!\INST10|clk_proc:COUNT[9]~q\ & (!\INST10|clk_proc:COUNT[8]~2\ & VCC))
-- \INST10|clk_proc:COUNT[9]~2\ = CARRY((\INST10|clk_proc:COUNT[9]~q\ & !\INST10|clk_proc:COUNT[8]~2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[9]~q\,
	datad => VCC,
	cin => \INST10|clk_proc:COUNT[8]~2\,
	combout => \INST10|clk_proc:COUNT[9]~1_combout\,
	cout => \INST10|clk_proc:COUNT[9]~2\);

\INST10|clk_proc:COUNT[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[9]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[9]~q\);

\INST10|clk_proc:COUNT[10]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|clk_proc:COUNT[10]~1_combout\ = \INST10|clk_proc:COUNT[10]~q\ $ (\INST10|clk_proc:COUNT[9]~2\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|clk_proc:COUNT[10]~q\,
	cin => \INST10|clk_proc:COUNT[9]~2\,
	combout => \INST10|clk_proc:COUNT[10]~1_combout\);

\INST10|clk_proc:COUNT[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST10|clk_proc:COUNT[10]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST10|clk_proc:COUNT[10]~q\);

\INST8|output_ns[2]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|output_ns[2]~0_combout\ = (!\INST8|current_state.S6~q\ & !\INST8|current_state.S7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \INST8|current_state.S6~q\,
	datad => \INST8|current_state.S7~q\,
	combout => \INST8|output_ns[2]~0_combout\);

\INST10|DOUT_TEMP[6]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|DOUT_TEMP[6]~0_combout\ = (\INST10|clk_proc:COUNT[10]~q\ & (((!\INST8|output_ns[2]~0_combout\)))) # (!\INST10|clk_proc:COUNT[10]~q\ & ((\INST8|current_state.S14~q\) # ((\INST8|current_state.S15~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S14~q\,
	datab => \INST8|current_state.S15~q\,
	datac => \INST10|clk_proc:COUNT[10]~q\,
	datad => \INST8|output_ns[2]~0_combout\,
	combout => \INST10|DOUT_TEMP[6]~0_combout\);

\INST8|WideOr8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr8~combout\ = (\INST8|current_state.S2~q\) # ((\INST8|current_state.S3~q\) # ((\INST8|current_state.S4~q\) # (\INST8|current_state.S5~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S2~q\,
	datab => \INST8|current_state.S3~q\,
	datac => \INST8|current_state.S4~q\,
	datad => \INST8|current_state.S5~q\,
	combout => \INST8|WideOr8~combout\);

\INST8|WideOr9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr9~0_combout\ = (\INST8|current_state.S10~q\) # ((\INST8|current_state.S11~q\) # ((\INST8|current_state.S12~q\) # (\INST8|current_state.S13~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S10~q\,
	datab => \INST8|current_state.S11~q\,
	datac => \INST8|current_state.S12~q\,
	datad => \INST8|current_state.S13~q\,
	combout => \INST8|WideOr9~0_combout\);

\INST8|WideOr7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr7~0_combout\ = (\INST8|current_state.S2~q\) # ((\INST8|current_state.S10~q\) # ((\INST8|current_state.S6~q\) # (\INST8|current_state.S14~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S2~q\,
	datab => \INST8|current_state.S10~q\,
	datac => \INST8|current_state.S6~q\,
	datad => \INST8|current_state.S14~q\,
	combout => \INST8|WideOr7~0_combout\);

\INST8|WideOr6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr6~0_combout\ = (\INST8|current_state.S0~q\ & (!\INST8|current_state.S4~q\ & (!\INST8|current_state.S12~q\ & !\INST8|current_state.S8~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S0~q\,
	datab => \INST8|current_state.S4~q\,
	datac => \INST8|current_state.S12~q\,
	datad => \INST8|current_state.S8~q\,
	combout => \INST8|WideOr6~0_combout\);

\INST8|WideOr7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr7~combout\ = (\INST8|WideOr7~0_combout\) # (!\INST8|WideOr6~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr7~0_combout\,
	datad => \INST8|WideOr6~0_combout\,
	combout => \INST8|WideOr7~combout\);

\INST8|WideOr6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr6~1_combout\ = (\INST8|current_state.S5~q\) # ((\INST8|current_state.S13~q\) # ((\INST8|current_state.S1~q\) # (\INST8|current_state.S9~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S5~q\,
	datab => \INST8|current_state.S13~q\,
	datac => \INST8|current_state.S1~q\,
	datad => \INST8|current_state.S9~q\,
	combout => \INST8|WideOr6~1_combout\);

\INST8|WideOr6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr6~combout\ = (\INST8|WideOr6~1_combout\) # (!\INST8|WideOr6~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr6~1_combout\,
	datad => \INST8|WideOr6~0_combout\,
	combout => \INST8|WideOr6~combout\);

\INST8|WideOr5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr5~0_combout\ = (\INST8|current_state.S10~q\) # ((\INST8|current_state.S11~q\) # ((\INST8|current_state.S8~q\) # (\INST8|current_state.S9~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S10~q\,
	datab => \INST8|current_state.S11~q\,
	datac => \INST8|current_state.S8~q\,
	datad => \INST8|current_state.S9~q\,
	combout => \INST8|WideOr5~0_combout\);

\INST8|WideOr3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr3~0_combout\ = (\INST8|current_state.S0~q\ & (!\INST8|current_state.S2~q\ & (!\INST8|current_state.S3~q\ & !\INST8|current_state.S1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S0~q\,
	datab => \INST8|current_state.S2~q\,
	datac => \INST8|current_state.S3~q\,
	datad => \INST8|current_state.S1~q\,
	combout => \INST8|WideOr3~0_combout\);

\INST8|WideOr5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr5~combout\ = (\INST8|WideOr5~0_combout\) # (!\INST8|WideOr3~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr5~0_combout\,
	datad => \INST8|WideOr3~0_combout\,
	combout => \INST8|WideOr5~combout\);

\INST8|WideOr3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr3~combout\ = (\INST8|current_state.S4~q\) # ((\INST8|current_state.S5~q\) # ((!\INST8|output_ns[2]~0_combout\) # (!\INST8|WideOr3~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S4~q\,
	datab => \INST8|current_state.S5~q\,
	datac => \INST8|WideOr3~0_combout\,
	datad => \INST8|output_ns[2]~0_combout\,
	combout => \INST8|WideOr3~combout\);

\INST5|blink_sig~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST5|blink_sig~0_combout\ = (\INST5|clk_divider:counter[2]~q\ & !\INST2|sreg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|clk_divider:counter[2]~q\,
	datad => \INST2|sreg\(1),
	combout => \INST5|blink_sig~0_combout\);

\INST5|blink_sig\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clkin_50~input_o\,
	d => \INST5|blink_sig~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \INST5|blink_sig~q\);

\INST10|DOUT[3]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|DOUT[3]~0_combout\ = (\INST8|WideOr5~0_combout\ & ((\INST8|WideOr6~1_combout\) # ((!\INST8|WideOr6~0_combout\)))) # (!\INST8|WideOr5~0_combout\ & (!\INST8|WideOr3~0_combout\ & ((\INST8|WideOr6~1_combout\) # (!\INST8|WideOr6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr5~0_combout\,
	datab => \INST8|WideOr6~1_combout\,
	datac => \INST8|WideOr6~0_combout\,
	datad => \INST8|WideOr3~0_combout\,
	combout => \INST10|DOUT[3]~0_combout\);

\INST9|dig1_ac[3]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST9|dig1_ac[3]~0_combout\ = (\INST8|WideOr3~combout\ & ((\INST10|DOUT[3]~0_combout\ & (\INST5|blink_sig~q\)) # (!\INST10|DOUT[3]~0_combout\ & ((\INST8|WideOr8~combout\))))) # (!\INST8|WideOr3~combout\ & (((\INST8|WideOr8~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST5|blink_sig~q\,
	datab => \INST8|WideOr8~combout\,
	datac => \INST8|WideOr3~combout\,
	datad => \INST10|DOUT[3]~0_combout\,
	combout => \INST9|dig1_ac[3]~0_combout\);

\INST8|output_ew[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|output_ew\(2) = (\INST8|current_state.S14~q\) # (\INST8|current_state.S15~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S14~q\,
	datab => \INST8|current_state.S15~q\,
	combout => \INST8|output_ew\(2));

\INST9|dig2_ac[3]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST9|dig2_ac[3]~0_combout\ = (\INST10|DOUT[3]~0_combout\ & ((\INST8|WideOr3~combout\ & (\INST8|WideOr9~0_combout\)) # (!\INST8|WideOr3~combout\ & ((\INST5|blink_sig~q\))))) # (!\INST10|DOUT[3]~0_combout\ & (\INST8|WideOr9~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr9~0_combout\,
	datab => \INST5|blink_sig~q\,
	datac => \INST10|DOUT[3]~0_combout\,
	datad => \INST8|WideOr3~combout\,
	combout => \INST9|dig2_ac[3]~0_combout\);

\INST8|WideOr3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST8|WideOr3~1_combout\ = (\INST8|current_state.S4~q\) # ((\INST8|current_state.S5~q\) # ((\INST8|current_state.S6~q\) # (\INST8|current_state.S7~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|current_state.S4~q\,
	datab => \INST8|current_state.S5~q\,
	datac => \INST8|current_state.S6~q\,
	datad => \INST8|current_state.S7~q\,
	combout => \INST8|WideOr3~1_combout\);

\INST10|DOUT[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|DOUT[0]~1_combout\ = \INST10|clk_proc:COUNT[10]~q\ $ (((\INST8|WideOr3~1_combout\) # (!\INST8|WideOr3~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr3~0_combout\,
	datac => \INST8|WideOr3~1_combout\,
	datad => \INST10|clk_proc:COUNT[10]~q\,
	combout => \INST10|DOUT[0]~1_combout\);

\INST10|DOUT[3]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|DOUT[3]~2_combout\ = (\INST10|clk_proc:COUNT[10]~q\ & (\INST8|WideOr8~combout\)) # (!\INST10|clk_proc:COUNT[10]~q\ & ((\INST8|WideOr9~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST8|WideOr8~combout\,
	datab => \INST8|WideOr9~0_combout\,
	datad => \INST10|clk_proc:COUNT[10]~q\,
	combout => \INST10|DOUT[3]~2_combout\);

\INST10|DOUT[3]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \INST10|DOUT[3]~3_combout\ = (\INST10|DOUT[3]~0_combout\ & ((\INST10|DOUT[0]~1_combout\ & (\INST10|DOUT[3]~2_combout\)) # (!\INST10|DOUT[0]~1_combout\ & ((\INST5|blink_sig~q\))))) # (!\INST10|DOUT[3]~0_combout\ & (\INST10|DOUT[3]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \INST10|DOUT[3]~2_combout\,
	datab => \INST5|blink_sig~q\,
	datac => \INST10|DOUT[3]~0_combout\,
	datad => \INST10|DOUT[0]~1_combout\,
	combout => \INST10|DOUT[3]~3_combout\);

\pb_n[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_pb_n(2),
	o => \pb_n[2]~input_o\);

\pb_n[3]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_pb_n(3),
	o => \pb_n[3]~input_o\);

\sw[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(0),
	o => \sw[0]~input_o\);

\sw[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(1),
	o => \sw[1]~input_o\);

\sw[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(2),
	o => \sw[2]~input_o\);

\sw[3]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(3),
	o => \sw[3]~input_o\);

\sw[4]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(4),
	o => \sw[4]~input_o\);

\sw[5]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(5),
	o => \sw[5]~input_o\);

\sw[6]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(6),
	o => \sw[6]~input_o\);

\sw[7]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(7),
	o => \sw[7]~input_o\);

ww_leds(0) <= \leds[0]~output_o\;

ww_leds(1) <= \leds[1]~output_o\;

ww_leds(2) <= \leds[2]~output_o\;

ww_leds(3) <= \leds[3]~output_o\;

ww_leds(4) <= \leds[4]~output_o\;

ww_leds(5) <= \leds[5]~output_o\;

ww_leds(6) <= \leds[6]~output_o\;

ww_leds(7) <= \leds[7]~output_o\;

ww_sm_clken_out <= \sm_clken_out~output_o\;

ww_blink_sig_out <= \blink_sig_out~output_o\;

ww_ns_a <= \ns_a~output_o\;

ww_ns_d <= \ns_d~output_o\;

ww_ns_g <= \ns_g~output_o\;

ww_ew_a <= \ew_a~output_o\;

ww_ew_d <= \ew_d~output_o\;

ww_ew_g <= \ew_g~output_o\;

ww_seg7_data(0) <= \seg7_data[0]~output_o\;

ww_seg7_data(1) <= \seg7_data[1]~output_o\;

ww_seg7_data(2) <= \seg7_data[2]~output_o\;

ww_seg7_data(3) <= \seg7_data[3]~output_o\;

ww_seg7_data(4) <= \seg7_data[4]~output_o\;

ww_seg7_data(5) <= \seg7_data[5]~output_o\;

ww_seg7_data(6) <= \seg7_data[6]~output_o\;

ww_seg7_char1 <= \seg7_char1~output_o\;

ww_seg7_char2 <= \seg7_char2~output_o\;
END structure;


