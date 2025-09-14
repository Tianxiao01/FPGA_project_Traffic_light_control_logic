--LS202,T11, Group member: Tianxiao Lou and Birdi Yuvraj Singh
library ieee;
use ieee.std_logic_1164.all;

entity holding_register is port (

            clk                 : in std_logic;  -- Clock input signal
            reset               : in std_logic;  -- Reset signal, clears the register
            register_clr        : in std_logic;  -- Register clear signal, clears stored value
            din                 : in std_logic;  -- Data input signal
            dout                : out std_logic  -- Data output signal
  );
 end holding_register;
 
 architecture circuit of holding_register is

    Signal sreg             : std_logic;  -- Internal signal to store register value

BEGIN
    process (clk) is
    BEGIN
        if (rising_edge(clk)) then  -- Execute on the rising edge of the clock
            sreg <= ((din OR sreg) AND (NOT (register_clr OR reset)));  -- Update register value based on input and control signals
        end if;
        dout <= sreg;  -- Assign stored value to output
    end process;
end circuit;
