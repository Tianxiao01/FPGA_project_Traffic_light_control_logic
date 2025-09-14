--LS202,T11, Group member: Tianxiao Lou and Birdi Yuvraj Singh
library ieee;
use ieee.std_logic_1164.all;


entity concatenate is
  port (
    sw0             : in std_logic;  -- Switch input (used in the commented part of the code)
    blink_signal    : in std_logic;  -- Blinking signal for display control
    state_no        : in std_logic_vector(3 downto 0);  -- Current state number (4-bit input)
    dig1_bc, dig2_bc : in std_logic_vector(2 downto 0); -- Input 3-bit binary digits for two displays
    dig1_ac, dig2_ac : out std_logic_vector(6 downto 0)  -- Output 7-bit segments for the two displays
  );
end concatenate;


architecture circuit of concatenate is
BEGIN

  process(state_no, blink_signal, dig1_bc, dig2_bc)
  BEGIN
    -- Check if the state is "0000" or "0001"
    IF (state_no = "0000" OR state_no = "0001") THEN
      -- Concatenate bits for the first and second display outputs
      -- Display for dig1_ac: the first 3 bits from dig1_bc, the blink_signal in the middle, and the last bit from dig1_bc
      dig1_ac <= dig1_bc(2) & "00" & blink_signal & "00" & dig1_bc(0);
      -- Display for dig2_ac: the bits from dig2_bc with zeros in between and blink_signal in the middle
      dig2_ac <= dig2_bc(2) & "00" & dig2_bc(1) & "00" & dig2_bc(0);

    -- Check if the state is "1000" or "1001"
    ELSIF (state_no = "1000" OR state_no = "1001") THEN
      -- Concatenate bits for the second and first displays in the opposite order
      -- Display for dig2_ac: the first 3 bits from dig2_bc, the blink_signal in the middle, and the last bit from dig2_bc
      dig2_ac <= dig2_bc(2) & "00" & blink_signal & "00" & dig2_bc(0);
      -- Display for dig1_ac: the bits from dig1_bc with zeros in between
      dig1_ac <= dig1_bc(2) & "00" & dig1_bc(1) & "00" & dig1_bc(0);

    -- If the state is not "0000", "0001", "1000", or "1001", use this default behavior
    ELSE
      -- Display for dig1_ac: concatenate the bits from dig1_bc with zeros in between
      dig1_ac <= dig1_bc(2) & "00" & dig1_bc(1) & "00" & dig1_bc(0);
      -- Display for dig2_ac: concatenate the bits from dig2_bc with zeros in between
      dig2_ac <= dig2_bc(2) & "00" & dig2_bc(1) & "00" & dig2_bc(0);
    END IF;
  END process;
END;
