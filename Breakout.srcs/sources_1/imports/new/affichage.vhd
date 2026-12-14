----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12.11.2024 21:15:22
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
use IEEE.NUMERIC_STD.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity affichage is
    port (
        clk          : in  std_logic;
        reset        : in  std_logic;
        ball_x : in STD_LOGIC_VECTOR (9 downto 0);
        ball_y : in STD_LOGIC_VECTOR (8 downto 0);
        brick_status : in STD_LOGIC_VECTOR (49 downto 0);
        paddle_x : in STD_LOGIC_VECTOR (9 downto 0);
        VGA_hs       : out std_logic;
        VGA_vs       : out std_logic;
        VGA_color    : out std_logic_vector(11 downto 0)  -- HARD_BPP NUMBER OF BITS IS 12
    );
end affichage;

architecture Behavioral of affichage is

    -- Signals for connecting the display_controller and VGA_bitmap_640x480 modules
    signal current_x       : std_logic_vector(9 downto 0);
    signal current_y       : std_logic_vector(8 downto 0);
    signal data_in       : std_logic_vector(2 downto 0);  -- 3-bit color depth as per display_controller
    signal data_write    : std_logic;

     --Initial state for the display_controller
    --signal ball_x        : std_logic_vector(9 downto 0) := "0101000000";  -- Initial ball position (x = 320)
    --signal ball_y        : std_logic_vector(8 downto 0) := "110110011";  -- Initial ball position (y = 435)
    --signal paddle_x      : std_logic_vector(9 downto 0) := "0101000000";  -- Initial paddle position (x = 320)
    --signal brick_status  : std_logic_vector(49 downto 0) := (others => '1');  -- Initial state: 50 bricks available
    
    -- Useless but practical
    signal palette_w: std_logic;
    signal palette_idx: std_logic_vector( 2 downto 0);
    signal palette_val:  std_logic_vector(11 downto 0);
    signal data_read: std_logic;
    signal data_rout: std_logic;
    signal end_of_frame: std_logic;
    signal data_out: std_logic_vector(2 downto 0);
    
begin

    --Instantiate the display_controller
    display_controller_inst : entity work.display_controller
        port map (
            clk        => clk,
            reset      => reset,
            
            ball_x     => ball_x,
            ball_y     => ball_y,
            paddle_x   => paddle_x,
            brick_status => brick_status,
            
            pixel_x    => current_x,
            pixel_y    => current_y,
            data_in    => data_in,
            data_write => data_write,
            
            data_read => data_read,
            palette_w => palette_w,
            palette_idx => palette_idx,
            palette_val => palette_val
        );

    -- Instantiate the VGA_bitmap_640x480
    VGA_bitmap_inst : entity work.VGA_bitmap_640x480
        generic map (
            RAM_BPP  => 3,          -- 3-bit data from display_controller
            HARD_BPP => 12,
            INDEXED => 0,
            READBACK => 0
        )
        port map (
            clk          => clk,
            reset        => reset,
            
            VGA_hs       => VGA_hs,
            VGA_vs       => VGA_vs,
            VGA_color    => VGA_color,
            
            pixel_x      => current_x,
            pixel_y      => current_y,
            data_in      => data_in,
            data_write   => data_write,
            
            data_read    => data_read,
            data_rout    => data_rout,
            data_out     => data_out,
            end_of_frame => end_of_frame,
            palette_w    => palette_w,
            palette_idx  => palette_idx,
            palette_val  => palette_val
        );

end Behavioral;

