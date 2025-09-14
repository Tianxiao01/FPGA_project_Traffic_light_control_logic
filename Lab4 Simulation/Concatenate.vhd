library ieee;
use ieee.std_logic_1164.all;
entity concatenate is port (
	blink_signal		: IN std_logic;
	state_no		: IN std_logic_vector(3 downto 0);
	dig1_bc,dig2_bc		: IN std_logic_vector(2 downto 0);
	dig1_ac,dig2_ac		: OUT std_logic_vector(6 downto 0)
  );
 end concatenate;
 
 
architecture circuit of concatenate is
BEGIN	
	process(state_no, blink_signal, dig1_bc, dig2_bc)
	BEGIN
	IF (state_no = "0000" OR state_no = "0001") THEN
		dig1_ac <= dig1_bc(2) & "00" & blink_signal & "00" & dig1_bc(0);
		dig2_ac <= dig2_bc(2) & "00" & dig2_bc(1) & "00" & dig2_bc(0);
	ELSIF (state_no = "1000" OR state_no = "1001") THEN
		dig2_ac <= dig2_bc(2) & "00" & blink_signal & "00" & dig2_bc(0);
		dig1_ac <= dig1_bc(2) & "00" & dig1_bc(1) & "00" & dig1_bc(0);
--	ELSIF (state_no = "1111") THEN
--		dig2_ac <= dig2_bc(2) & "00" & dig2_bc(1) & "00" & blink_signal;
--		dig1_ac <= blink_signal & "00" & dig1_bc(1) & "00" & dig1_bc(0);
	ELSE
		dig1_ac <= dig1_bc(2) & "00" & dig1_bc(1) & "00" & dig1_bc(0);
		dig2_ac <= dig2_bc(2) & "00" & dig2_bc(1) & "00" & dig2_bc(0);
	END IF;
	END process;
END;
