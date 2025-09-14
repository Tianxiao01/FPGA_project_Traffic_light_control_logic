--LS202,T11, Group member: Tianxiao Lou and Birdi Yuvraj Singh
LIBRARY ieee;  
USE ieee.std_logic_1164.ALL;  
USE ieee.numeric_std.ALL;  

ENTITY LogicalStep_Lab4_top IS  
   PORT
	(
    clkin_50 : in std_logic; -- The 50 MHz FPGA clock input
    rst_n : in std_logic; -- The RESET input (ACTIVE LOW)
    pb_n : in std_logic_vector(3 downto 0); -- The push-button inputs (ACTIVE LOW)
    sw : in std_logic_vector(7 downto 0); -- The switch inputs
    leds : out std_logic_vector(7 downto 0); -- Output LEDs for displaying project details
    sm_clken1, blink_sig1: OUT std_logic; -- Clock enable and blink signal outputs
    NS_a, NS_d, NS_g: OUT std_logic; -- Traffic light signals for North-South direction
    EW_a, EW_d, EW_g: OUT std_logic; -- Traffic light signals for East-West direction
    seg7_data : out std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment display
    seg7_char1 : out std_logic; -- Segment 7 display digit selector 1
    seg7_char2 : out std_logic -- Segment 7 display digit selector 2
	);
END LogicalStep_Lab4_top;

ARCHITECTURE SimpleCircuit OF LogicalStep_Lab4_top IS  -- Define architecture
   component segment7_mux port (  						-- Component for 7-segment display multiplexing
             clk : in std_logic := '0'; 				-- Clock input
             DIN2 : in std_logic_vector(6 downto 0); -- Segment input for second digit
             DIN1 : in std_logic_vector(6 downto 0); -- Segment input for first digit
             DOUT : out std_logic_vector(6 downto 0); -- Segment output
             DIG2 : out std_logic; -- Digit 2 select signal
             DIG1 : out std_logic -- Digit 1 select signal
   );
   end component;

   component clock_generator port ( 
            sim_mode : in boolean; -- Simulation mode
            reset : in std_logic; -- Reset input
            clkin : in std_logic; -- Clock input
            sm_clken : out std_logic; -- Clock enable output
            blink : out std_logic -- Blink signal output
  );
   end component;

   component pb_filters port (  
            clkin : in std_logic; -- Clock input
            rst_n : in std_logic; -- Reset input
            rst_n_filtered : out std_logic; -- Filtered reset output
            pb_n : in std_logic_vector (3 downto 0); -- Push-button input
            pb_n_filtered : out std_logic_vector(3 downto 0) -- Filtered push-button output
 );
   end component;

   component pb_inverters port ( 
            rst_n : in std_logic; -- Reset input
            rst : out std_logic; -- Inverted reset output
            pb_n_filtered : in std_logic_vector (3 downto 0); -- Filtered push-button input
            pb : out std_logic_vector(3 downto 0) -- Inverted push-button output
  );
   end component;

   component synchronizer port (  
            clk : in std_logic; -- Clock input
            reset : in std_logic; -- Reset input
            din : in std_logic; -- Data input
            dout : out std_logic -- Data output
  );
   end component;

   component holding_register port (  
            clk : in std_logic; -- Clock input
            reset : in std_logic; -- Reset input
            register_clr : in std_logic; -- Clear register signal
            din : in std_logic; -- Data input
            dout : out std_logic -- Data output
  );
   end component;

   component State_Machine Port (  
        sw0 : IN std_logic; -- Switch input
        clk_input, reset, clk_en : IN std_logic; -- Clock, reset, and enable signals
        crossRequest_ns, crossRequest_ew : IN std_logic; -- Crosswalk request inputs
        output_ns, output_ew : OUT std_logic_vector(2 downto 0); -- Traffic light outputs
        crossSignal_ns, crossSignal_ew : OUT std_logic; -- Crosswalk signals
        ns_reg_clr, ew_reg_clr : OUT std_logic; -- Register clear signals
        state_no : OUT std_logic_vector(3 downto 0) -- State number output
  );
  end component;

  component concatenate is port (  
        sw0 : IN std_logic; -- Switch input
        blink_signal : IN std_logic; -- Blink signal
        state_no : IN std_logic_vector(3 downto 0); -- State number
        dig1_bc, dig2_bc : IN std_logic_vector(2 downto 0); -- Digit inputs
        dig1_ac, dig2_ac : OUT std_logic_vector(6 downto 0) -- Digit outputs
  );
  end component;

CONSTANT sim_mode : boolean := TRUE; -- Set to FALSE for FPGA board, TRUE for simulation

SIGNAL rst, rst_n_filtered, synch_rst, synch_pb0, synch_pb1 : std_logic; -- Reset and synchronization signals
SIGNAL sm_clken, blink_sig : std_logic; -- Clock enable and blink signals
SIGNAL pb_n_filtered, pb : std_logic_vector(3 downto 0); -- Push-button signals
SIGNAL dig1_bc, dig2_bc : std_logic_vector(2 downto 0); -- Binary-coded digit signals
SIGNAL dig1_ac, dig2_ac : std_logic_vector(6 downto 0); -- 7-segment display signals
SIGNAL crossRequest_ns, crossRequest_ew : std_logic; -- Crosswalk request signals
SIGNAL ns_reg_clr, ew_reg_clr : std_logic; -- Register clear signals
SIGNAL state_no : std_logic_vector(3 downto 0); -- State number signal
SIGNAL sw0 : std_logic; -- Switch signal

BEGIN
INST0: pb_filters port map (clkin_50, rst_n, rst_n_filtered, pb_n, pb_n_filtered); -- Push-button filtering
INST1: pb_inverters port map (rst_n_filtered, rst, pb_n_filtered, pb); -- Invert push-button signals
INST2: synchronizer port map (clkin_50, '0', rst, synch_rst); -- Synchronize reset signal
INST3: synchronizer port map (clkin_50, synch_rst, pb(0), synch_pb0); -- Synchronize push-button 0
INST4: synchronizer port map (clkin_50, synch_rst, pb(1), synch_pb1); -- Synchronize push-button 1
INST5: synchronizer port map (clkin_50, synch_rst, sw(0), sw0); -- Synchronize switch 0
INST6: clock_generator port map (sim_mode, synch_rst, clkin_50, sm_clken , blink_sig); -- Clock generation
INST7: holding_register port map (clkin_50, synch_rst, ns_reg_clr, synch_pb0, crossRequest_ns); -- Hold NS request
INST8: holding_register port map (clkin_50, synch_rst, ew_reg_clr, synch_pb1, crossRequest_ew); -- Hold EW request
INST9: State_Machine port map (sw0, clkin_50, synch_rst, sm_clken, crossRequest_ns, crossRequest_ew, dig2_bc, dig1_bc, leds(0), leds(2), ns_reg_clr, ew_reg_clr, state_no); -- State machine
leds(7 downto 4) <= state_no; -- Assign state number to LEDs
INST10: concatenate port map (sw0, blink_sig, state_no, dig2_bc, dig1_bc, dig2_ac, dig1_ac); -- Concatenation
INST11: segment7_mux port map (clkin_50, dig2_ac, dig1_ac, seg7_data, seg7_char2, seg7_char1); -- 7-segment mux
END SimpleCircuit;
