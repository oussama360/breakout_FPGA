----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/30/2024 05:47:55 PM
-- Design Name: 
-- Module Name: top_level - Behavioral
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

entity top_level is


    Port ( 
            --game
           btn_right : in STD_LOGIC;
           btn_left : in STD_LOGIC;
           btn_start : in STD_LOGIC;
           clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           
           --affichage
           
            VGA_hs       : out std_logic;
            VGA_vs       : out std_logic;
            VGA_color    : out std_logic_vector(11 downto 0) ;
            
           --sept segments
           
          anodes : out STD_LOGIC_VECTOR (7 downto 0);
           segments: out std_logic_vector(6 downto 0);
           dp: out std_logic;
           
           --audio "vfx"
             ampPWM : out STD_LOGIC;
           ampSD : out STD_LOGIC
           
           );


end top_level;

architecture Behavioral of top_level is


SIGNAL ball_x :  STD_LOGIC_VECTOR (9 downto 0);
signal ball_y :  STD_LOGIC_VECTOR (8 downto 0);
signal brick_status : STD_LOGIC_VECTOR (49 downto 0);
signal paddle_x : STD_LOGIC_VECTOR (9 downto 0);
signal score:STD_LOGIC_VECTOR (13 downto 0);
signal beep : std_logic;


begin


game_core:entity work.game 
 port map(
    clk=>clk,
    reset=>reset,
    ball_x=>ball_x,
    ball_y=>ball_y,
    bricks=>brick_status,
    raquette_pos=>paddle_x,
    btn_left=>btn_left,
    btn_right=>btn_right,
    btn_start=>btn_start,
    score=>score,
    collision=>beep
    
 );


VGA:entity work.affichage 
 port map(
    clk=>clk,
    reset=>reset,
    ball_x=>ball_x,
    ball_y=>ball_y,
    brick_status=>  brick_status  ,
    paddle_x=>paddle_x,
    VGA_hs=>VGA_hs,
    VGA_vs=>VGA_vs,
    VGA_color=>VGA_color 
 );

score_disp: entity work.segments_disp
    port map(
    clk=>clk ,
    reset=>reset,
    score=>score,
    anodes=>anodes,
    DP=>DP,
    segments=>segments
    );
    
audioutput : entity work.BeepGenerator
    port map(
    clk=>clk ,
    signal_in=>beep,
    ampPWM=>ampPWM,
    ampSD=>ampSD
    );


end Behavioral;
