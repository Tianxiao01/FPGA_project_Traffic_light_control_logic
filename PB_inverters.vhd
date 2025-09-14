-- LS202, T11, Group member: Tianxiao Lou and Birdi Yuvraj Singh

library ieee;
use ieee.std_logic_1164.all;



entity PB_inverters is port (
	rst_n				: in	std_logic;  -- Active-low reset input
	rst				: out std_logic;  -- Active-high reset output
 	pb_n_filtered	: in  std_logic_vector (3 downto 0); -- Filtered push-button inputs (active low)
	pb					: out	std_logic_vector(3 downto 0)	-- Push-button outputs (active high)						 
	); 
end PB_inverters;

architecture ckt of PB_inverters is

begin
rst <= NOT(rst_n); -- Invert the active-low reset to generate an active-high reset
pb <= NOT(pb_n_filtered); -- Invert active-low push-button inputs to generate active-high outputs

end ckt;
