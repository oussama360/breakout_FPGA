----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 4.1.2024 11:30:02
-- Design Name: 
-- Module Name: segments_disp - Behavioral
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

entity segments_disp is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           score: in std_logic_vector(13 downto 0);
           anodes : out STD_LOGIC_VECTOR (7 downto 0);
           DP: out std_logic;
           segments : out STD_LOGIC_VECTOR (6 downto 0));
end segments_disp;

architecture Behavioral of segments_disp is


signal ce_7: std_logic;
signal segments1, segments2, segments3, segments4, segments5, segments6, segments7, segments8: std_logic_vector(6 downto 0);
signal mod8_out: std_logic_vector(2 downto 0);

begin

multiplexeur: entity work.multiplexor
port map(
cmd=>mod8_out,
e0=> segments1,
e1=> segments2,
e2=> segments3,
e3=> segments4,
e4=> segments5,
e5=> segments6,
e6=> segments7,
e7=> segments8,
mux8_out => segments
);

clock:entity work.ce_7seg
port map(
clk=> clk,
reset=>reset,
ce_7=>ce_7);

decoder:entity work.display
port map(
score  => score,
        segments1  => segments1,
        segments2  => segments2,
        segments3  => segments3,
        segments4  => segments4,
        segments5  => segments5,
        segments6  => segments6,
        segments7  => segments7,
        segments8  => segments8
        
);

modulo8:entity work.mod8
port map(
clk=>clk,
reset=>reset,
c_e=>ce_7,
AN=>anodes,
mod8_out=>mod8_out);


DP<='1';
end Behavioral;
