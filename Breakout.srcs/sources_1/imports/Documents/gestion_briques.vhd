library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity gestion_briques is
    Port ( 
           ball_x : in STD_LOGIC_VECTOR (9 downto 0);
           ball_y : in STD_LOGIC_VECTOR (8 downto 0);
           rst_brick : in STD_LOGIC;
           clk : in std_logic;
           win : out std_logic;
           brick_restantes : out STD_LOGIC_VECTOR (49 downto 0)
    );
end gestion_briques;

architecture Behavioral of gestion_briques is
    constant blocks_max_x : integer := 5;
    constant blocks_max_y : integer := 10;
   
    -- Brick dimensions
    constant BRICK_WIDTH  : integer := 60;
    constant BRICK_HEIGHT : integer := 36;
    constant BRICK_SPACING : integer := 2;
    constant BRICKS_PER_ROW : integer := 10;
    constant BRICK_ROWS : integer := 5;
    
    
    signal bricks : STD_LOGIC_VECTOR (49 downto 0):=(others => '1');
    signal block_x : integer range 0 to blocks_max_x := 0;
    signal block_y : integer range 0 to blocks_max_y := 0;

    
begin

    calculate_coordinates: process (clk)
    begin
        if rising_edge(clk) then
            if rst_brick = '1' then
                bricks <= (others => '1'); 
            else
                block_x <= to_integer(unsigned(ball_x)) / 62;
                block_y <= to_integer(unsigned(ball_y)) / 40;
  
          
                     for row in 0 to BRICK_ROWS - 1 loop
                        for col in 0 to BRICKS_PER_ROW - 1 loop
                            if bricks(row * BRICKS_PER_ROW + col) = '1' then
                                if unsigned(ball_x) >= col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_x) < col * (BRICK_WIDTH + BRICK_SPACING) + BRICK_SPACING + BRICK_WIDTH and
                                   unsigned(ball_y) >= row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING and
                                   unsigned(ball_y) < row * (BRICK_HEIGHT + BRICK_SPACING) + BRICK_SPACING + BRICK_HEIGHT then
                                    bricks(col + row * BRICKS_PER_ROW) <= '0';
                                end if;
                            end if;
                        end loop;
                    end loop;
              
            end if;
        end if;
    end process calculate_coordinates;

    check_win: process (clk)
    begin
        if rising_edge(clk) then
            if unsigned(bricks) = to_unsigned(0, 50) then
                 win<='1';
            else 
                win<='0';
            end if;
        end if;
    end process check_win;


    brick_restantes <= bricks;

end Behavioral;
