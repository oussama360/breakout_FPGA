----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12.11.2024 21:15:22
-- Design Name: 
-- Module Name: display_controller - Behavioral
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
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity display_controller is
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        
        -- Inputs 
        ball_x        : in  std_logic_vector(9 downto 0);
        ball_y        : in  std_logic_vector(8 downto 0);
        paddle_x      : in  std_logic_vector(9 downto 0);
        brick_status  : in  std_logic_vector(49 downto 0);  -- Each bit represents whether a brick is present or not

        -- Outputs to VGA bitmap module
        pixel_x       : out std_logic_vector(9 downto 0);
        pixel_y       : out std_logic_vector(8 downto 0);
        data_in       : out std_logic_vector(2 downto 0);  -- Color coding : 3 bits per pixel 
        data_write    : out std_logic;
        
        -- Useless but practical
        data_read : out STD_LOGIC;
        palette_w : out STD_LOGIC;
        palette_idx : out STD_LOGIC_VECTOR (2 downto 0);
        palette_val : out STD_LOGIC_VECTOR (11 downto 0)
        );
end display_controller;

architecture Behavioral of display_controller is

    signal current_x : std_logic_vector(9 downto 0) := (others => '0');
    signal current_y : std_logic_vector(8 downto 0) := (others => '0');
    
    signal color : std_logic_vector(2 downto 0) := "000"; -- Default : black screen
    signal write_enable : std_logic := '0';

    -- Paddle and ball dimensions
    constant BALL_WIDTH  : integer := 15;
    constant BALL_HEIGHT : integer := 15;
    constant PADDLE_WIDTH : integer := 100;
    constant PADDLE_HEIGHT : integer := 10;
    constant PADDLE_Y_MIN : integer := 460;
    constant PADDLE_Y_MAX : integer := 470;

    -- Brick dimensions
    constant BRICK_WIDTH  : integer := 60;
    constant BRICK_HEIGHT : integer := 36;
    constant BRICK_SPACING : integer := 2;
    constant BRICKS_PER_ROW : integer := 10;
    constant BRICK_ROWS : integer := 5;
    
    -- Screen dimensions
    constant SCREEN_WIDTH : integer :=640;
    constant SCREEN_HEIGHT : integer :=480;


begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                current_x <= (others => '0');
                current_y <= (others => '0');
                write_enable <= '0';
            else
                -- Increment pixel coordinates
                if to_integer(unsigned(current_x)) < SCREEN_WIDTH - 1 then
                    current_x <= std_logic_vector(unsigned(current_x) + 1);
                else
                    current_x <= (others => '0');
                    if to_integer(unsigned(current_y)) < SCREEN_HEIGHT - 1 then
                        current_y <= std_logic_vector(unsigned(current_y) + 1);
                    else
                        current_y <= (others => '0');
                    end if;
                end if;
                
                -- Default color (black)
                color <= "000"; -- No color by default
                write_enable <= '1'; -- Reset write_enable
                
                -- Determine what to draw based on coordinates
                
                
                -- Draw ball
                if unsigned(current_x) >= unsigned(ball_x) and
                   unsigned(current_x) < unsigned(ball_x) + BALL_WIDTH and
                   unsigned(current_y) >= unsigned(ball_y) and
                   unsigned(current_y) < unsigned(ball_y) + BALL_HEIGHT then
                    color <= "111"; -- Ball color (white)
                    write_enable <= '1';
                
                -- Draw paddle
                elsif unsigned(current_x) >= unsigned(paddle_x) and
                      unsigned(current_x) < unsigned(paddle_x) + PADDLE_WIDTH and
                      unsigned(current_y) >= PADDLE_Y_MIN and
                      unsigned(current_y) < PADDLE_Y_MAX then 
                    
                    color <= "011"; -- Paddle color (yellow)
                    write_enable <= '1';

                -- Check if within brick boundaries
                else
                    for row in 0 to BRICK_ROWS - 1 loop
                        for col in 0 to BRICKS_PER_ROW - 1 loop
                            if brick_status(row * BRICKS_PER_ROW + col) = '1' then
                                if unsigned(current_x) >= col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(current_x) < col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING + BRICK_WIDTH and
                                   unsigned(current_y) >= row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(current_y) < row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING + BRICK_HEIGHT then
                                    color <= "100"; -- Brick color (red)
                                    case row is
                                        when 0 => color <= "001"; -- Red
                                        when 1 => color <= "010"; -- Green
                                        when 2 => color <= "100"; -- Blue
                                        when 3 => color <= "110"; -- Cyan
                                        when 4 => color <= "101"; -- Magenta
                                        when others => color <= "000"; -- Black (default)
                                    end case;
                                    write_enable <= '1';
                                end if;
                            end if;
                        end loop;
                    end loop;
                end if;
            end if;
        end if;
    end process;

    -- Outputs
    pixel_x <= current_x;
    pixel_y <= current_y;
    data_in <= color;
    data_write <= write_enable;
    data_read<='0';
    palette_w<='0';
    palette_idx<="000";
    palette_val<="000000000000";

end Behavioral;


