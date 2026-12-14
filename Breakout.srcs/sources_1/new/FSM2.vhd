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

entity game_fsm is
    Port (
        clk           : in  std_logic;  
        reset         : in  std_logic;  
        start_button  : in  std_logic;  -- Start/Restart button
        bricks_gone   : in  std_logic;
        ground_hit    : in  std_logic;  -- Ball missed paddle signal
        
        ball_move     : out std_logic;  -- Ball movement signal
        reset_bricks     : out std_logic;  -- Reset the state of the bricks
        reset_ball     : out std_logic;  -- Reset the ball posiion
        breakout      : out std_logic;  -- Breakout game text display signal(unused)
        
        win_port      : out std_logic;  -- Win state signal
        lose_port     : out std_logic   -- Lose state signal
    );
end game_fsm;

architecture Behavioral of game_fsm is
    -- Declare states
    type state_type is (idle, play, win, lose);
    signal current_state, next_state : state_type := idle;

begin
    -- Sequential Process: State Transition
    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= win; -- since the "win" state reset everything we used it to transfer the reset signal to other components 
        elsif rising_edge(clk) then
            current_state <= next_state; -- Update to next state
        end if;
    end process;

    -- Combinational Process: Next State Logic and Outputs
    process(current_state, start_button, bricks_gone, ground_hit)
    begin
        -- Default Outputs
        ball_move   <= '0';
        reset_bricks <= '0';
        reset_ball   <= '0';
        breakout    <= '0';
        win_port    <= '0';
        lose_port   <= '0';
        next_state  <= current_state;

        case current_state is
            when idle =>
                breakout <= '1';     -- Display "BREAKOUT"
               -- reset_all <= '1';    -- Reset all components
                if start_button = '1' then
                    next_state <= play; -- Move to play state
                end if;

            when play =>
                ball_move <= '1';    -- Enable ball movement
                if bricks_gone = '1' then
                    next_state <= win; -- Move to win state
                elsif ground_hit = '1' then
                    next_state <= lose; -- Move to lose state
                end if;

            when win =>
                win_port <= '1';     -- Indicate win state
                reset_ball <= '1';
                reset_bricks <= '1';--refil the bricks
               -- if start_button = '1' then
                    next_state <= idle; --then return to idle to restart again
               -- end if;

            when lose =>
                lose_port <= '1';    -- Indicate lose state
                reset_ball <= '1';
                
               -- if start_button = '1' then
                    next_state <= idle; -- return the ball to the initial position
               -- end if;

            when others =>
                next_state <= idle; -- Fallback to idle
        end case;
    end process;

end Behavioral;