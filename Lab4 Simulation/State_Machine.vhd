library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

Entity State_Machine IS Port
(
 sw0						: IN std_logic;
 clk_input, reset,clk_en			: IN std_logic;
 crossRequest_ns, crossRequest_ew		: IN std_logic;
 output_ns,output_ew				: OUT std_logic_vector(2 downto 0);
 crossSignal_ns,crossSignal_ew			: OUT std_logic;
 ns_reg_clr, ew_reg_clr				: OUT std_logic;
 state_no					: OUT std_logic_vector(3 downto 0)

 );
END ENTITY;
 

 Architecture SM of State_Machine is
 
 

 
 TYPE STATE_NAMES IS (S0, S1, S2, S3, S4, S5, S6, S7,S8,S9,S10,S11,S12,S13,S14,S15);   -- list all the STATE_NAMES values

 
 SIGNAL current_state, next_state	:  STATE_NAMES;     	-- signals of type STATE_NAMES


 BEGIN
 

 -------------------------------------------------------------------------------
 --State Machine:
 -------------------------------------------------------------------------------

 -- REGISTER_LOGIC PROCESS EXAMPLE
 
Register_Section: PROCESS (clk_input)  -- this process updates with a clock
BEGIN
	IF(rising_edge(clk_input)) THEN
		IF (reset = '1') THEN
			current_state <= S0;
		ELSIF (clk_en='1') THEN
			current_state <= next_State;
		END IF;
	END IF;
END PROCESS;	



-- TRANSITION LOGIC PROCESS EXAMPLE

Transition_Section: PROCESS (current_state,crossRequest_ns,crossRequest_ew) 
BEGIN

  CASE current_state IS
        WHEN S0 =>	
			IF ((crossRequest_ns /= '1') AND (crossRequest_ew = '1')) THEN
				next_state <= S6;
			ELSE
				next_state <= S1;
			END IF;

         WHEN S1 =>		
			IF ((crossRequest_ns /= '1') AND (crossRequest_ew = '1')) THEN
				next_state <= S6;
			ELSE
				next_state <= S2;
			END IF;

         WHEN S2 =>		
				next_state <= S3;
				
         WHEN S3 =>		
				next_state <= S4;

         WHEN S4 =>		
					next_state <= S5;

         WHEN S5 =>		
					next_state <= S6;
				
         WHEN S6 =>		
				next_state <= S7;
				
         WHEN S7 =>		
				next_state <= S8;
				
         WHEN S8 =>		
			IF ((crossRequest_ns = '1') AND (crossRequest_ew /= '1')) THEN
				next_state <= S14;
			ELSE
				next_state <= S9;
			END IF;
				
         WHEN S9 =>		
			IF ((crossRequest_ns = '1') AND (crossRequest_ew /= '1')) THEN
				next_state <= S14;
			ELSE
				next_state <= S10;
			END IF;
				
         WHEN S10 =>		
				next_state <= S11;
				
         WHEN S11 =>		
				next_state <= S12;
				
         WHEN S12 =>		
				next_state <= S13;
				
         WHEN S13 =>		
				next_state <= S14;
				
         WHEN S14 =>		
				next_state <= S15;
				
	 WHEN S15 =>	
--				IF (sw0 = '1') THEN
--					next_state <= S15;
--				ELSE
					next_state <= S0;
--				END IF;
				
	  END CASE;
 END PROCESS;
 

-- DECODER SECTION PROCESS EXAMPLE (MOORE FORM SHOWN)

Decoder_Section: PROCESS (current_state) 


BEGIN
ns_reg_clr <= '0';
ew_reg_clr <= '0';
     CASE current_state IS
	  
         WHEN S0 =>		
			output_ns<="000";
			output_ew<="001";
			state_no <= "0000";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
			
         WHEN S1 =>		
			output_ns<="000";
			output_ew<="001";
			state_no <= "0001";
			crossSignal_ns <='0';
			crossSignal_ew <='0';

         WHEN S2 =>		
			output_ns<="010";
			output_ew<="001";
			state_no <= "0010";
			crossSignal_ns <='1';
			crossSignal_ew <='0';
			
         WHEN S3 =>		
			output_ns<="010";
			output_ew<="001";
			state_no <= "0011";
			crossSignal_ns <='1';
			crossSignal_ew <='0';

         WHEN S4 =>		
			output_ns<="010";
			output_ew<="001";
			state_no <= "0100";
			crossSignal_ns <='1';
			crossSignal_ew <='0';

         WHEN S5 =>		
			output_ns<="010";
			output_ew<="001";
			state_no <= "0101";
			crossSignal_ns <='1';
			crossSignal_ew <='0';
			
         WHEN S6 =>		
			ns_reg_clr <= '1';
			output_ns<="100";
			output_ew<="001";
			state_no <= "0110";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
				
         WHEN S7 =>		
			output_ns<="100";
			output_ew<="001";
			state_no <= "0111";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
				
         WHEN S8 =>		
 			output_ns<="001";
			output_ew<="000";
			state_no <= "1000";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
			
         WHEN S9 =>		
 			output_ns<="001";
			output_ew<="000";
			state_no <= "1001";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
			
         WHEN S10 =>		
 			output_ns<="001";
			output_ew<="010";
			state_no <= "1010";
			crossSignal_ns <='0';
			crossSignal_ew <='1';
			
         WHEN S11 =>		
 			output_ns<="001";
			output_ew<="010";
			state_no <= "1011";
			crossSignal_ns <='0';
			crossSignal_ew <='1';
			
         WHEN S12 =>		
 			output_ns<="001";
			output_ew<="010";
			state_no <= "1100";
			crossSignal_ns <='0';
			crossSignal_ew <='1';
			
         WHEN S13 =>		
 			output_ns<="001";
			output_ew<="010";
			state_no <= "1101";
			crossSignal_ns <='0';
			crossSignal_ew <='1';
			
         WHEN S14 =>		
			ew_reg_clr <= '1';
 			output_ns<="001";
			output_ew<="100";
			state_no <= "1110";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
			
         WHEN S15 =>		
 			output_ns<="001";
			output_ew<="100";
			state_no <= "1111";
			crossSignal_ns <='0';
			crossSignal_ew <='0';
			
	  END CASE;
 END PROCESS;

 END ARCHITECTURE SM;
