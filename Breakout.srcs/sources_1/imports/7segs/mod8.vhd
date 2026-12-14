library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mod8 is
    Port ( c_e : in STD_LOGIC;
           clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           AN : out STD_LOGIC_VECTOR (7 downto 0);
           mod8_out : out STD_LOGIC_VECTOR (2 downto 0));
end mod8;

architecture Behavioral of mod8 is
signal counter: unsigned( 2 downto 0):=to_unsigned(0,3);
begin
clocking:process(clk)
begin
    if(clk'event and clk='1') then
        if(reset='1') then
            counter<=to_unsigned(0,3);
         else
            if(c_e='1') then
                
                if(counter=to_unsigned(7,3)) then
                    counter<=to_unsigned(0,3);
                else
                    counter<=counter+to_unsigned(1,3);
                end if;
            end if;
         end if;
    end if;
end process clocking;
counting:process(counter)
begin
case(counter) is
    when "000" => AN<="11111110";
    when "001" => AN<="11111101";
    when "010" => AN<="11111011";
    when "011" => AN<="11110111";
    when "100" => AN<="11101111";
    when "101" => AN<="11011111";
    when "110" => AN<="10111111";
    when "111" => AN<="01111111";
    when others => AN<="11111111";
end case;

mod8_out<=std_logic_vector(counter);
end process counting;
end Behavioral;