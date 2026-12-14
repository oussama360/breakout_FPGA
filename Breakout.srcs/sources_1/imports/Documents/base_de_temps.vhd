library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity clock_divider is
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        speed_factor : in  integer;
        clk_out : out STD_LOGIC
    );
end clock_divider;

architecture Behavioral of clock_divider is

    constant BASE_DIV_FACTOR : integer := 500000;
    constant DECREASE_FACTOR : integer := 5000;
    
    signal counter : integer := 1;
    
    signal clk_reg    : std_logic := '0';
    
begin
    process(clk)
    begin
        if(clk'event and clk = '1') then
           -- if(reset = '1') then
           --     counter <= 1;
           --     clk_reg <= '0';
           -- else  
                if(counter = (BASE_DIV_FACTOR - ((speed_factor )* DECREASE_FACTOR) )) then  
                    clk_reg <= '1';
                    counter <= 1;
                else
                    counter <= counter + 1;
                    clk_reg <= '0';
                end if;
          --  end if;
        end if;
    end process;

    clk_out <= clk_reg;
end Behavioral;