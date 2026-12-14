----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2024 08:37:57 PM
-- Design Name: 
-- Module Name: collision_detect - Behavioral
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
--block to detect collision 

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity collision_detect is
    Port ( bricks : in STD_LOGIC_VECTOR (49 downto 0);
           bar_pos : in STD_LOGIC_VECTOR (9 downto 0);
           ball_x : in STD_LOGIC_VECTOR (9 downto 0);
           ball_y : in STD_LOGIC_VECTOR (8 downto 0);
           
           collision_wall : out STD_LOGIC;
           collision_bar : out STD_LOGIC;
           collision_brick : out STD_LOGIC;
           
           game_lost : out std_logic;
           
           collision_horizontal : out STD_LOGIC;
           collision_vertical : out STD_LOGIC;
       
           clk : in std_logic ;
           rst: in std_logic 
           );
end collision_detect;

architecture Behavioral of collision_detect is
constant RIGHT_WALL_X : integer := 2;--constants related to di
constant LEFT_WALL_X : integer := 625;
constant UP_WALL_y : integer := 10;
constant DOWN_WALL_y : integer := 480;
-- Brick dimensions
    constant BRICK_WIDTH  : integer := 60;
    constant BRICK_HEIGHT : integer := 36;
    constant BRICK_SPACING : integer := 2;
    constant BRICKS_PER_ROW : integer := 10;
    constant BRICK_ROWS : integer := 5;
--unused    
--constant BLOCK_MAX_X : integer := 640;
--constant BLOCK_MAX_Y : integer := 200;
--constant BLOCK_MIN_X : integer := 1;
--constant BLOCK_MIN_Y : integer := 1;

constant BAR_Y : integer := 455;
constant BAR_width : integer := 100;
 constant PADDLE_WIDTH : integer := 100;
    constant PADDLE_HEIGHT : integer := 10;
    constant PADDLE_Y_MIN : integer := 445;
    constant PADDLE_Y_MAX : integer := 455;



--repété dans les deux blocks collision_detect et gestion_briques   
constant blocks_max_x : integer := 5;
constant blocks_max_y : integer := 10;
signal block_x : integer range 0 to blocks_max_x := 0;
signal block_y : integer range 0 to blocks_max_y := 0;


begin


process(clk)
    begin
        if(clk'event and clk = '1') then
           if(rst = '1') then--reset condition
               collision_wall<='0';
               collision_bar<='0';
               collision_brick<='0';
               collision_horizontal<='0';
               collision_vertical<='0';
               
            else
                collision_wall<='0';--initial values of the outputs
               collision_bar<='0';
               collision_brick<='0';
               collision_horizontal<='0';
               collision_vertical<='0';
                 
                --wall collision 
                if (to_integer(unsigned(ball_x)) >= LEFT_WALL_X OR to_integer(unsigned(ball_x)) <= RIGHT_WALL_X )then
                    collision_wall<='1';
                    collision_vertical<='1';
                end if;    
            
                if to_integer(unsigned(ball_Y)) <= UP_wall_Y then
                    collision_wall<='1';
                    collision_horizontal<='1';
                end if;    
                
                if to_integer(unsigned(ball_y)) >= DOWN_WALL_Y then 
                    game_lost<='1';
                else 
                    game_lost<='0';
                end if;
                --bar collision
               
                
                if unsigned(ball_x) >= unsigned(bar_pos) and
                      unsigned(ball_x) < unsigned(bar_pos) + PADDLE_WIDTH and
                      unsigned(ball_y) >= PADDLE_Y_MIN and
                      unsigned(ball_y) < PADDLE_Y_MAX then 
                    
                    collision_bar<='1';
                    collision_horizontal<='1';
                end if;
                
                --brick collision 
                
                --colision droite
               for row in 0 to BRICK_ROWS - 1 loop
                        for col in 0 to BRICKS_PER_ROW - 1 loop
                            if bricks(row * BRICKS_PER_ROW + col) = '1' then
                                if unsigned(ball_x) >= col * (BRICK_WIDTH + BRICK_SPACING)  and
                                   unsigned(ball_x) < col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_y) >= row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_y) < row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING + BRICK_HEIGHT then
                                     collision_vertical<='1';
                                     collision_brick<='1';
                                end if;
                            end if;
                        end loop;
                    end loop;


                --colision gauche
               for row in 0 to BRICK_ROWS - 1 loop
                        for col in 0 to BRICKS_PER_ROW - 1 loop
                            if bricks(row * BRICKS_PER_ROW + col) = '1' then
                                if unsigned(ball_x) >= col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_WIDTH and
                                   unsigned(ball_x) < col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING + BRICK_WIDTH and
                                   unsigned(ball_y) >= row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_y) < row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING + BRICK_HEIGHT then
                                     collision_vertical<='1';
                                     collision_brick<='1';
                                end if;
                            end if;
                        end loop;
                    end loop;
                    
               
                --colision up
               for row in 0 to BRICK_ROWS - 1 loop
                        for col in 0 to BRICKS_PER_ROW - 1 loop
                            if bricks(row * BRICKS_PER_ROW + col) = '1' then
                                if unsigned(ball_x) >= col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_x) < col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING + BRICK_WIDTH and
                                   unsigned(ball_y) >= row * (BRICK_HEIGHT + BRICK_SPACING)  and
                                   unsigned(ball_y) < row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING  then
                                     collision_horizontal<='1';
                                     collision_brick<='1';
                                end if;
                            end if;
                        end loop;
                    end loop;     
                
                
                --colision down
               for row in 0 to BRICK_ROWS - 1 loop
                        for col in 0 to BRICKS_PER_ROW - 1 loop
                            if bricks(row * BRICKS_PER_ROW + col) = '1' then
                                if unsigned(ball_x) >= col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_x) < col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING + BRICK_WIDTH and
                                   unsigned(ball_y) >= row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_HEIGHT  and
                                   unsigned(ball_y) < row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING + BRICK_HEIGHT then
                                     collision_horizontal<='1';
                                     collision_brick<='1';
                                end if;
                            end if;
                        end loop;
                    end loop;
            end if;
        end if;
    
    
    
    end process;


end Behavioral;
