library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity reg_B is
    Port (  
        clk   : in std_logic;
        INPUT : in std_logic;
        OUTPUT : out std_logic
    );
end reg_B;

architecture Behavioral of reg_B is

signal reg_INPUT : std_logic;
signal delayed_INPUT : std_logic; -- Additional register to maintain the signal for one more clock cycle

begin

    reg : process(clk)
    begin
        if rising_edge(clk) then
            -- Stage 1: Register INPUT
            reg_INPUT <= INPUT;
            
            -- Stage 2: Use delayed_INPUT to hold the value for one more clock cycle
            delayed_INPUT <= reg_INPUT;

            -- OUTPUT logic based on the registered and delayed signals
            OUTPUT <= (delayed_INPUT xor reg_INPUT) and reg_INPUT;
        end if;
    end process;

end Behavioral;
