----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2024 08:37:57 PM
-- Design Name: 
-- Module Name: game - Behavioral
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

entity game is
    Port ( btn_right : in STD_LOGIC;
           btn_left : in STD_LOGIC;
           btn_start : in STD_LOGIC;
           clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           score : out STD_LOGIC_VECTOR (13 downto 0);
           ball_x : out STD_LOGIC_VECTOR (9 downto 0);
           ball_y : out STD_LOGIC_VECTOR (8 downto 0);
           bricks : out STD_LOGIC_VECTOR (49 downto 0);
           raquette_pos : out STD_LOGIC_VECTOR (9 downto 0);
           collision : out std_logic
           );
          
          
end game;


architecture Behavioral of game is



--general game signals 
signal Sbricks : STD_LOGIC_VECTOR (49 downto 0);
signal gameclock : std_logic;
signal reset_ball : std_logic;
signal reset_bricks : std_logic;

signal game_start_edge : std_logic;--added to solve a bug with the start signal being continus
signal game_lost :  std_logic;
signal game_won : std_logic;
signal game_start : std_logic;

signal s_score:STD_LOGIC_VECTOR (13 downto 0);
--coordinates signals
signal bar_pos :  STD_LOGIC_VECTOR (9 downto 0);
signal s_ball_x :  STD_LOGIC_VECTOR (9 downto 0);
signal s_ball_y :  STD_LOGIC_VECTOR (8 downto 0);

--collision signals
signal collision_wall :  STD_LOGIC;
signal collision_bar :  STD_LOGIC;
signal collision_brick :  STD_LOGIC;
signal collision_horizontal :  STD_LOGIC;
signal collision_vertical :  STD_LOGIC;
                  
--edge collision signals (for detecteur collision)
signal collision_horizontal_edge :  STD_LOGIC;
signal collision_vertical_edge :  STD_LOGIC;

begin 
timebase: entity work.clock_divider
  Port map (
        clk       =>clk,
        reset       =>reset,
       speed_factor =>to_integer(unsigned(s_score)),          
        clk_out       =>gameclock
    );


collision_detection: entity work.collision_detect
  Port map (
        clk       =>gameclock,
        rst       =>reset,
        bricks=>sbricks,
        bar_pos=>bar_pos,
        ball_x =>s_ball_x, 
        ball_y =>s_ball_y,  
       
       collision_wall=>collision_wall,
       collision_brick=>collision_brick,
       collision_bar=>collision_bar,
       game_lost=>game_lost,
       collision_horizontal=>collision_horizontal,
       collision_vertical=>collision_vertical 
    );

brick_gest: entity work.gestion_briques
  Port map (
        clk=>gameclock,
        rst_brick=>reset_bricks,
        ball_x =>s_ball_x, 
        ball_y =>s_ball_y,  
        win=>game_won,
        brick_restantes=>sbricks
    );
    
 horizontal_edge_detector: entity work.REG_B
  Port map (
        clk       =>gameclock,
        INPUT  =>collision_horizontal,
        OUTPUT =>collision_horizontal_edge
    );
vertical_edge_detector: entity work.REG_B
  Port map (
        clk       =>gameclock,
        INPUT  =>collision_vertical,
        OUTPUT =>collision_vertical_edge
    );
    
mouvement_balle: entity work.mvm_balle
  Port map (
        clk       =>gameclock,
        rst_ball_pos=>reset_ball,
        ball_x =>s_ball_x, 
        ball_y =>s_ball_y,
       raquette_x=>bar_pos,
        collision_vertical=>collision_vertical_edge,
        collision_horizontal=>collision_horizontal_edge,
        game_start=>game_start_edge
            );
mouvement_raquette : entity work.mvt_raquette
  Port map (
        clk       =>clk,
        rst       =>reset,
        left=>btn_left,
        right=>btn_right,
        raquette_x=>bar_pos,
        gclk=>gameclock
    );
mscore_counter : entity work.score_count    
  Port map (
        clk       =>gameclock,
        rst       =>reset,
        score_enable=>collision_brick,
        lose=>game_lost,
        score=>s_score
    );

FSMachine : entity work.game_fsm 
    port map (
        clk       =>gameclock,
        reset       =>reset,
        start_button =>btn_start,
        bricks_gone=> game_won,
        ground_hit => game_lost,
        reset_bricks=>reset_bricks,
        reset_ball=>reset_ball,
         ball_move=>game_start
    );

start_edge: entity work.REG_B
  Port map (
        clk       =>gameclock,
        INPUT  =>game_start,
        OUTPUT =>game_start_edge
    );




bricks<=sbricks;
ball_x<=s_ball_x;
ball_y<=s_ball_y;
raquette_pos<=bar_pos;
score<=s_score;
collision<=collision_vertical or collision_horizontal;

end Behavioral;
