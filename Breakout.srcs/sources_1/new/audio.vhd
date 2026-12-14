library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity BeepGenerator is
    Port ( clk : in STD_LOGIC;
           signal_in : in STD_LOGIC;
           ampPWM : out STD_LOGIC;
           ampSD : out STD_LOGIC);
end BeepGenerator;

architecture Behavioral of BeepGenerator is
    signal counter : INTEGER := 0;
    signal pwm_counter : INTEGER := 0;
    signal audiout : std_logic := '0';
    constant BEEP_DURATION : INTEGER := 1000000; -- Adjust this value for beep duration
    constant BEEP_FREQUENCY : INTEGER := 1000; -- Adjust this value for beep frequency
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if signal_in = '1' then
                counter <= BEEP_DURATION;
            elsif counter > 0 then
                counter <= counter - 1;
            end if;

            if counter > 0 then
                pwm_counter <= pwm_counter + 1;
                if pwm_counter >= (50000000 / BEEP_FREQUENCY) then
                    pwm_counter <= 0;
                    audiout <= NOT audiout;
                end if;
            else
                audiout <= '0';
            end if;
        end if;
    end process;
    
    ampSD <= '1';
    ampPWM<=audiout;
end Behavioral;
