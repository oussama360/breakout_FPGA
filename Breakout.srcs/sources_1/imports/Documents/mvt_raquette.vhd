----------------------------------------------------------------------------------
-- Company: 
-- Engineer:sassi ou 
-- 
-- Create Date: 11/08/2024 08:37:57 PM
-- Design Name: 
-- Module Name: mvt_raquette - Behavioral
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
use IEEE.NUMERIC_STD.ALL;


entity mvt_raquette is
    Port ( left : in STD_LOGIC;
           right : in STD_LOGIC;
           gclk : in STD_LOGIC;
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           raquette_x : out STD_LOGIC_VECTOR (9 downto 0));
end mvt_raquette;

architecture Behavioral of mvt_raquette is
signal counter_updown : unsigned(9 downto 0) := to_unsigned(270, 10); 

 constant SCREEN_WIDTH : integer :=640;
 constant PADDLE_WIDTH : integer := 100;
 constant PADDLE_MAX : integer := SCREEN_WIDTH-PADDLE_WIDTH-4;
 
begin

process(gclk)
begin
if(rising_edge(gclk)) then
    if(rst='1') then
         counter_updown <= to_unsigned(270, 10);
    elsif left = '1' and counter_updown>=1 then
         counter_updown <= counter_updown - 2; -- move left by 2
         
    elsif right = '1' and counter_updown<= PADDLE_MAX then
            counter_updown <= counter_updown + 2; -- move right by 2
        end if;
 end if;
end process;
 raquette_x <= std_logic_vector(counter_updown);



end Behavioral;
