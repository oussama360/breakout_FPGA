library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity multiplexor is
    Port ( cmd : in STD_LOGIC_VECTOR (2 downto 0);
           e0 : in STD_LOGIC_VECTOR (6 downto 0);
           e1 : in STD_LOGIC_VECTOR (6 downto 0);
           e2 : in STD_LOGIC_VECTOR (6 downto 0);
           e3 : in STD_LOGIC_VECTOR (6 downto 0);
           e4 : in STD_LOGIC_VECTOR (6 downto 0);--non utilisés
           e5 : in STD_LOGIC_VECTOR (6 downto 0);
           e6 : in STD_LOGIC_VECTOR (6 downto 0);
           e7 : in STD_LOGIC_VECTOR (6 downto 0);
           mux8_out : out STD_LOGIC_VECTOR (6 downto 0));
end multiplexor;

architecture Behavioral of multiplexor is

begin
process(cmd,e0,e1,e2,e3,e4,e5,e6,e7)
begin
case cmd is
    when "000" => mux8_out<=e0;
    when "001" => mux8_out<=e1;
    when "010" => mux8_out<=e2;
    when "011" => mux8_out<=e3;
    when "100" => mux8_out<=e4;
    when "101" => mux8_out<=e5;
    when "110" => mux8_out<=e6;
    when "111" => mux8_out<=e7;
    when others => mux8_out<="0000000";
end case ;
end process;


end Behavioral;