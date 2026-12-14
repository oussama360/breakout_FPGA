--horloge avec un different frequence pour l'affichage 7 segments

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity ce_7seg is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           ce_7 : out STD_LOGIC);
end ce_7seg;

architecture Behavioral of ce_7seg is
signal ce_cible : integer:=100000000/3000;
signal ce_counter : integer:=0;

begin
process(clk,reset)
begin
if(clk'event and clk='1') then
    if(reset='1') then
        ce_counter<=0;
        ce_7<='0';
     else
        if(ce_counter=ce_cible) then
            ce_7<='1';
            ce_counter<=0;
         else
            ce_counter<=ce_counter+1;
            ce_7<='0';
         end if;
      end if;
 end if;
 
 end process;


end Behavioral;
