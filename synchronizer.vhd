-- LS202, T11   Group Members: Tianxiao Lou and Birdi Yuvraj Singh  
library ieee;
use ieee.std_logic_1164.all;

entity synchronizer is 
  port (
    clk    : in std_logic;  -- Clock input
    reset  : in std_logic;  -- Reset input
    din    : in std_logic;  -- Data input
    dout   : out std_logic  -- Data output
  );
end synchronizer;


architecture circuit of synchronizer is

  --  a 2-bit register to hold the shifted value
  signal sreg : std_logic_vector(1 downto 0);

begin

  process (clk) is
  begin
    -- Check for the rising edge of the clock
    if (rising_edge(clk)) then
      -- If reset is active (high), reset the shift register to "00"
      if (reset = '1') then
        sreg <= "00";  -- Reset the shifter register
      else
        -- Otherwise, shift the input signal into the register
        sreg <= sreg(0) & din;  -- Shift the input signal into the register
      end if;
    end if;
    
    -- The output 'dout' is the most recent bit in the shift register
    dout <= sreg(1);  -- Assign the second bit of the register to the output
  end process;

end circuit;
