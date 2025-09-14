
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY LogicalStep_Lab4_top IS
   PORT
	(
    clkin_50	    : in	std_logic;							-- The 50 MHz FPGA Clockinput
	rst_n			: in	std_logic;							-- The RESET input (ACTIVE LOW)
	pb_n			: in	std_logic_vector(3 downto 0); -- The push-button inputs (ACTIVE LOW)
 	sw   			: in  	std_logic_vector(7 downto 0); -- The switch inputs
    leds			: out 	std_logic_vector(7 downto 0);	-- for displaying the the lab4 project details
	-------------------------------------------------------------
 sm_clken_out, blink_sig_out: OUT std_logic;
 ns_a, ns_d, ns_g: OUT std_logic;
 ew_a, ew_d, ew_g: OUT std_logic;
	-- you can add temporary output ports here if you need to debug your design 
	-- or to add internal signals for your simulations
	-------------------------------------------------------------
	
   seg7_data 	: out 	std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment
	seg7_char1  : out	std_logic;							-- seg7 digi selectors
	seg7_char2  : out	std_logic							-- seg7 digi selectors
	);
END LogicalStep_Lab4_top;

ARCHITECTURE SimpleCircuit OF LogicalStep_Lab4_top IS
   component segment7_mux port (
             clk        	: in  	std_logic := '0';
			 DIN2 			: in  	std_logic_vector(6 downto 0);	--bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DIN1 			: in  	std_logic_vector(6 downto 0); --bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DOUT			: out	std_logic_vector(6 downto 0);
			 DIG2			: out	std_logic;
			 DIG1			: out	std_logic
   );
   end component;

   component clock_generator port (
			sim_mode			: in boolean;
			reset				: in std_logic;
            clkin      		    : in  std_logic;
			sm_clken			: out	std_logic;
			blink		  		: out std_logic
  );
   end component;

    component pb_filters port (
			clkin				: in std_logic;
			rst_n				: in std_logic;
			rst_n_filtered	    : out std_logic;
			pb_n				: in  std_logic_vector (3 downto 0);
			pb_n_filtered	    : out	std_logic_vector(3 downto 0)							 
 );
   end component;

	component pb_inverters port (
			rst_n				: in  std_logic;
			rst				    : out	std_logic;							 
			pb_n_filtered	    : in  std_logic_vector (3 downto 0);
			pb					: out	std_logic_vector(3 downto 0)							 
  );
   end component;
	
	component synchronizer port(
			clk					: in std_logic;
			reset					: in std_logic;
			din					: in std_logic;
			dout					: out std_logic
  );
   end component; 
  component holding_register port (
			clk					: in std_logic;
			reset					: in std_logic;
			register_clr		: in std_logic;
			din					: in std_logic;
			dout					: out std_logic
  );
  end component;	
	component State_Machine Port
	(
 	clk_input, reset,clk_en			: IN std_logic;
 	crossRequest_ns, crossRequest_ew		: IN std_logic;
 	output_ns,output_ew				: OUT std_logic_vector(2 downto 0);
 	crossSignal_ns,crossSignal_ew			: OUT std_logic;
 	ns_reg_clr, ew_reg_clr				: OUT std_logic;
 	state_no					: OUT std_logic_vector(3 downto 0)
 	);
  end component;

  component concatenate is port (
	blink_signal		: IN std_logic;
	state_no		: IN std_logic_vector(3 downto 0);
	dig1_bc,dig2_bc		: IN std_logic_vector(2 downto 0);
	dig1_ac,dig2_ac		: OUT std_logic_vector(6 downto 0)
  );
  end component;

----------------------------------------------------------------------------------------------------
	CONSTANT	sim_mode								: boolean := TRUE;  -- set to FALSE for LogicalStep board downloads																						-- set to TRUE for SIMULATIONS
	SIGNAL rst, rst_n_filtered, synch_rst,synch_pb0,synch_pb1			    : std_logic;
	SIGNAL sm_clken, blink_sig							: std_logic; 
	SIGNAL pb_n_filtered, pb							: std_logic_vector(3 downto 0); 
	SIGNAL dig1_bc,dig2_bc							: std_logic_vector(2 downto 0);
	SIGNAL dig1_ac,dig2_ac							: std_logic_vector(6 downto 0);
 	SIGNAL crossRequest_ns, crossRequest_ew		: std_logic;
 	SIGNAL ns_reg_clr, ew_reg_clr			: std_logic;
	SIGNAL state_no					: std_logic_vector(3 downto 0);
	
BEGIN
----------------------------------------------------------------------------------------------------
INST0: pb_filters		port map (clkin_50, rst_n, rst_n_filtered, pb_n, pb_n_filtered);
INST1: pb_inverters		port map (rst_n_filtered, rst, pb_n_filtered, pb);
INST2: synchronizer     port map (clkin_50,'0', rst, synch_rst);
INST3: synchronizer     port map (clkin_50,synch_rst, pb(0), synch_pb0);	
INST4: synchronizer     port map (clkin_50,synch_rst, pb(1), synch_pb1);		
INST5: clock_generator 	port map (sim_mode, synch_rst, clkin_50,sm_clken , blink_sig);
INST6: holding_register port map (clkin_50,synch_rst,'0',synch_pb0,crossRequest_ns);
INST7: holding_register port map (clkin_50,synch_rst,'0',synch_pb1,crossRequest_ew);
INST8: State_Machine    port map (clkin_50,synch_rst,sm_clken,crossRequest_ns,crossRequest_ew,dig2_bc,dig1_bc,leds(0),leds(2),ns_reg_clr,ew_reg_clr,state_no);
leds(7 downto 4) <= state_no;
INST9: concatenate	port map (blink_sig,state_no,dig2_bc,dig1_bc,dig2_ac,dig1_ac);
INST10: segment7_mux	port map (clkin_50,dig2_ac,dig1_ac,seg7_data,seg7_char2,seg7_char1);
-------------------------------------------------------------------------
sm_clken_out <= sm_clken;
blink_sig_out <=blink_sig;
leds(3) <= crossRequest_ew;
leds(1) <= crossRequest_ns;
ns_a <= dig2_ac(0);
ns_g <= dig2_ac(3);
ns_d <= dig2_ac(6);
ew_a <= dig1_ac(0);
ew_g <= dig1_ac(3);
ew_d <= dig1_ac(6);
END SimpleCircuit;
