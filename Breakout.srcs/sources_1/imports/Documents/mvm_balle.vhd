----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2024 08:37:57 PM
-- Design Name: 
-- Module Name: mvm_balle - Behavioral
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

entity mvm_balle is
    Port ( ball_x : out STD_LOGIC_VECTOR (9 downto 0);
           ball_y : out STD_LOGIC_VECTOR (8 downto 0);
           raquette_x : in STD_LOGIC_VECTOR (9 downto 0);
           clk : in STD_LOGIC;
           rst_ball_pos : in STD_LOGIC;
           game_start : in STD_LOGIC;
           collision_vertical : in STD_LOGIC;
           collision_horizontal : in STD_LOGIC);
end mvm_balle;

architecture Behavioral of mvm_balle is
constant X_INIT : integer := 320;
constant Y_INIT : integer := 435;
constant half_BAR_width : integer := 50;

signal x_velocity : signed(2 downto 0):=to_signed(0, 3);
signal y_velocity : signed(2 downto 0):=to_signed(0, 3);
signal folow_raquette : std_logic:='1';

signal x : unsigned(9 downto 0):=to_unsigned(x_init, 10);
signal y : unsigned(8 downto 0):=to_unsigned(Y_init, 9);

begin

update_coordinates:process(clk)
    begin
    
         if(rst_ball_pos = '1') then
                x<=to_unsigned(X_INIT, 10);
                y<=to_unsigned(Y_INIT, 9);
                x_velocity<=to_signed(0, 3);
                y_velocity<=to_signed(0, 3);
                folow_raquette<='1';
            else
            if(clk'event and clk = '1') then
          
   
                if(folow_raquette='0') then 
                    x <= unsigned(x_velocity + signed(x));
                    y <= unsigned(y_velocity + signed(y));
               else 
                    x <= unsigned(raquette_x)+ to_unsigned(half_BAR_width,10);
                    y <= to_unsigned(Y_INIT, 9);
               
               end if ;
            
            
                   
                if(collision_vertical='1')then
                x_velocity<= -x_velocity;
                end if;
            
            if(collision_horizontal='1')then
                y_velocity<= -y_velocity;
                    if(x_velocity=0)then 
                        x_velocity<=to_signed(1,3);
                end if;
             end if;
              
            
             
            if(game_start='1') then 
                y_velocity<=to_signed(-1,3);
                folow_raquette<='0';
            end if ; 
            
           
            end if;
         end if; 
end process update_coordinates;


ball_x<=std_logic_vector(x);

ball_y<=std_logic_vector(y);
end Behavioral;
