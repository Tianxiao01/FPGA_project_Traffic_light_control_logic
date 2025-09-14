-- LS202, T11   Group Members: Tianxiao Lou and Birdi Yuvraj Singh  

library ieee;
use ieee.std_logic_1164.all;  
use ieee.numeric_std.all;     

Entity State_Machine IS Port
(
    sw0                     : IN std_logic; -- Switch input
    clk_input, reset, clk_en : IN std_logic; -- Clock signal, reset signal, and clock enable
    crossRequest_ns, crossRequest_ew : IN std_logic; -- Crosswalk request signals for north-south and east-west directions
    output_ns, output_ew     : OUT std_logic_vector(2 downto 0); -- Output signals for traffic lights (north-south, east-west)
    crossSignal_ns, crossSignal_ew : OUT std_logic; -- Pedestrian crossing signals (north-south, east-west)
    ns_reg_clr, ew_reg_clr   : OUT std_logic; -- Register clear signals for north-south and east-west
    state_no                : OUT std_logic_vector(3 downto 0); -- Output to indicate the current state number
);
END ENTITY;

Architecture SM of State_Machine is

    -- Define all possible states of the state machine
    TYPE STATE_NAMES IS (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15);

    -- Signal declarations for current and next state
    SIGNAL current_state, next_state : STATE_NAMES;

BEGIN

-------------------------------------------------------------------
-- State Machine: Registers and Logic
-------------------------------------------------------------------

-- Register Logic: Updates the current state on clock edge
Register_Section: PROCESS (clk_input)
BEGIN
    IF (rising_edge(clk_input)) THEN  -- Check for rising edge of the clock
        IF (reset = '1') THEN  -- If reset is active, set the state to S0
            current_state <= S0;
        ELSIF (clk_en = '1') THEN  -- If clock enable is active, update to the next state
            current_state <= next_State;
        END IF;
    END IF;
END PROCESS;

-- Transition Logic: Defines state transitions based on inputs
Transition_Section: PROCESS (current_state, crossRequest_ns, crossRequest_ew)
BEGIN
    CASE current_state IS
        WHEN S0 =>
            IF ((crossRequest_ns /= '1') AND (crossRequest_ew = '1')) THEN
                next_state <= S6; -- If crosswalk request is for east-west, go to S6
            ELSE
                next_state <= S1; -- Otherwise, go to S1
            END IF;

        WHEN S1 =>
            IF ((crossRequest_ns /= '1') AND (crossRequest_ew = '1')) THEN
                next_state <= S6; -- If crosswalk request is for east-west, go to S6
            ELSE
                next_state <= S2; -- Otherwise, go to S2
            END IF;

        WHEN S2 =>
            next_state <= S3; -- Go to S3

        WHEN S3 =>
            next_state <= S4; -- Go to S4

        WHEN S4 =>
            next_state <= S5; -- Go to S5

        WHEN S5 =>
            next_state <= S6; -- Go to S6

        WHEN S6 =>
            next_state <= S7; -- Go to S7

        WHEN S7 =>
            next_state <= S8; -- Go to S8

        WHEN S8 =>
            IF ((crossRequest_ns = '1') AND (crossRequest_ew /= '1')) THEN
                next_state <= S14; -- If crosswalk request is for north-south, go to S14
            ELSE
                next_state <= S9; -- Otherwise, go to S9
            END IF;

        WHEN S9 =>
            IF ((crossRequest_ns = '1') AND (crossRequest_ew /= '1')) THEN
                next_state <= S14; -- If crosswalk request is for north-south, go to S14
            ELSE
                next_state <= S10; -- Otherwise, go to S10
            END IF;

        WHEN S10 =>
            next_state <= S11; -- Go to S11

        WHEN S11 =>
            next_state <= S12; -- Go to S12

        WHEN S12 =>
            next_state <= S13; -- Go to S13

        WHEN S13 =>
            next_state <= S14; -- Go to S14

        WHEN S14 =>
            next_state <= S15; -- Go to S15

        WHEN S15 =>
            next_state <= S0; -- Go back to S0
    END CASE;
END PROCESS;

-- Decoder Logic: Defines output based on the current state
Decoder_Section: PROCESS (current_state)
BEGIN
    ns_reg_clr <= '0'; -- Default to not clear the north-south register
    ew_reg_clr <= '0'; -- Default to not clear the east-west register

    CASE current_state IS
        WHEN S0 =>
            output_ns <= "000"; -- No output for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0000"; -- State 0
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S1 =>
            output_ns <= "000"; -- No output for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0001"; -- State 1
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S2 =>
            output_ns <= "010"; -- Output "010" for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0010"; -- State 2
            crossSignal_ns <= '1'; -- Crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S3 =>
            output_ns <= "010"; -- Output "010" for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0011"; -- State 3
            crossSignal_ns <= '1'; -- Crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S4 =>
            output_ns <= "010"; -- Output "010" for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0100"; -- State 4
            crossSignal_ns <= '1'; -- Crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S5 =>
            output_ns <= "010"; -- Output "010" for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0101"; -- State 5
            crossSignal_ns <= '1'; -- Crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S6 =>
            ns_reg_clr <= '1'; -- Clear the north-south register
            output_ns <= "100"; -- Output "100" for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0110"; -- State 6
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S7 =>
            output_ns <= "100"; -- Output "100" for north-south
            output_ew <= "001"; -- Output "001" for east-west
            state_no <= "0111"; -- State 7
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S8 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "000"; -- Output "000" for east-west
            state_no <= "1000"; -- State 8
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S9 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "000"; -- Output "000" for east-west
            state_no <= "1001"; -- State 9
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S10 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "010"; -- Output "010" for east-west
            state_no <= "1010"; -- State 10
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '1'; -- Crosswalk signal for east-west

        WHEN S11 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "010"; -- Output "010" for east-west
            state_no <= "1011"; -- State 11
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '1'; -- Crosswalk signal for east-west

        WHEN S12 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "010"; -- Output "010" for east-west
            state_no <= "1100"; -- State 12
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '1'; -- Crosswalk signal for east-west

        WHEN S13 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "010"; -- Output "010" for east-west
            state_no <= "1101"; -- State 13
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '1'; -- Crosswalk signal for east-west

        WHEN S14 =>
            ew_reg_clr <= '1'; -- Clear the east-west register
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "100"; -- Output "100" for east-west
            state_no <= "1110"; -- State 14
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west

        WHEN S15 =>
            output_ns <= "001"; -- Output "001" for north-south
            output_ew <= "100"; -- Output "100" for east-west
            state_no <= "1111"; -- State 15
            crossSignal_ns <= '0'; -- No crosswalk signal for north-south
            crossSignal_ew <= '0'; -- No crosswalk signal for east-west
    END CASE;
END PROCESS;

END ARCHITECTURE SM;
