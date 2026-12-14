----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2024 08:37:57 PM
-- Design Name: 
-- Module Name: score_count - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity score_count is
Port ( score_enable: in std_logic;
            clk: in std_logic; 
           rst: in std_logic;  
           lose: in std_logic; 
           score: out std_logic_vector(13 downto 0) 
     );
end score_count;

architecture Behavioral of score_count is
signal counter: unsigned(13 downto 0) := to_unsigned(0, 14);
begin

process(clk)
begin
if(rising_edge(clk)) then
    if(rst='1') then
         counter <= to_unsigned(1, 14);
    else
        if(score_enable='1')then
            counter <= counter + 1;
        end if;
        if(lose='1' and counter > to_unsigned(20, 14)) then
            counter <= counter - to_unsigned(20, 14);
        end if;
    end if;
 end if;
end process;
 score <= std_logic_vector(counter);

end Behavioral;
