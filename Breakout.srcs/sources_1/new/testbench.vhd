----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
--
-- Create Date: 11/08/2024 08:37:57 PM
-- Design Name: 
-- Module Name: game_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: Testbench for the game module
--
-- Dependencies: game module
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY game_tb IS
END game_tb;

ARCHITECTURE Behavioral OF game_tb IS

    -- Component declaration for the Unit Under Test (UUT)
    COMPONENT game
        PORT(
            btn_right : IN STD_LOGIC;
            btn_left : IN STD_LOGIC;
            btn_start : IN STD_LOGIC;
            clk : IN STD_LOGIC;
            reset : IN STD_LOGIC;
            score : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
            ball_x : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
            ball_y : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
            bricks : OUT STD_LOGIC_VECTOR(49 DOWNTO 0);
            raquette_pos : OUT STD_LOGIC_VECTOR(10 DOWNTO 0)
        );
    END COMPONENT;

    -- Signals to connect to the UUT
    SIGNAL btn_right : STD_LOGIC := '0';
    SIGNAL btn_left : STD_LOGIC := '0';
    SIGNAL btn_start : STD_LOGIC := '0';
    SIGNAL clk : STD_LOGIC := '0';
    SIGNAL reset : STD_LOGIC := '0';
    SIGNAL score : STD_LOGIC_VECTOR(10 DOWNTO 0);
    SIGNAL ball_x : STD_LOGIC_VECTOR(10 DOWNTO 0);
    SIGNAL ball_y : STD_LOGIC_VECTOR(10 DOWNTO 0);
    SIGNAL bricks : STD_LOGIC_VECTOR(49 DOWNTO 0);
    SIGNAL raquette_pos : STD_LOGIC_VECTOR(10 DOWNTO 0);

    -- Clock period
    CONSTANT clk_period : TIME := 10 ns;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: game PORT MAP (
        btn_right => btn_right,
        btn_left => btn_left,
        btn_start => btn_start,
        clk => clk,
        reset => reset,
        score => score,
        ball_x => ball_x,
        ball_y => ball_y,
        bricks => bricks,
        raquette_pos => raquette_pos
    );

    -- Clock process
    clk_process : PROCESS
    BEGIN
        WHILE TRUE LOOP
            clk <= '0';
            WAIT FOR clk_period / 2;
            clk <= '1';
            WAIT FOR clk_period / 2;
        END LOOP;
    END PROCESS;

    -- Stimulus process
    stim_proc: PROCESS
    BEGIN
        -- Initialize inputs
        btn_right <= '0';
        btn_left <= '0';
        btn_start <= '0';
        reset <= '1';

        -- Wait for global reset
        WAIT FOR 20 ns;
        reset <= '0';

        -- Start game
        btn_start <= '1';
        WAIT FOR 2000 ns;
        btn_start <= '0';

        -- Move raquette to the left
        btn_left <= '1';
        WAIT FOR 100 ns;
        btn_left <= '0';

        -- Move raquette to the right
        btn_right <= '1';
        WAIT FOR 100 ns;
        btn_right <= '0';

        -- Simulate game reset
        reset <= '1';
        WAIT FOR 20 ns;
        reset <= '0';

        -- Observe the outputs for a while
        WAIT FOR 500 ns;

        -- Stop simulation
        WAIT;
    END PROCESS;

END Behavioral;
