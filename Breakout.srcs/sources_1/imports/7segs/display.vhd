library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Utilisation de NUMERIC_STD pour les calculs avec unsigned

entity display is
    Port (
        score  : in  STD_LOGIC_VECTOR(13 downto 0); -- Score du joueur 1 (14 bits max, [0-9999])
        segments1  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments2  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments3  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments4  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments5  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments6  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments7  : out STD_LOGIC_VECTOR(6 downto 0);  -- Controle des segments (7 bits)
        segments8  : out STD_LOGIC_VECTOR(6 downto 0)  -- Controle des segments (7 bits)
    );
end display;

architecture Behavioral of display is
    
    
    signal seg_out   : STD_LOGIC_VECTOR(6 downto 0);  -- Sortie des segments

    -- Score divises en units, dizaines, centaines et milliers
    signal score_int : unsigned(13 downto 0); -- Utilisation de unsigned pour les calculs
    signal ones , tens, hundreds, thousands : integer range 0 to 9; -- Modifie en integer

begin
        -- Conversion des scores en unsigned pour faciliter les calculs
        score_int <= unsigned(score);

        -- Extraction des unites, dizaines, centaines et milliers pour le joueur 1
        ones     <= to_integer(score_int) / 1  mod 10;  -- unites (division par 1)
        tens      <= to_integer(score_int) / 10 mod 10;  -- Dizaines (division par 10)
        hundreds  <= to_integer(score_int) / 100 mod 10; -- Centaines (division par 100)
        thousands <= to_integer(score_int) / 1000 mod 10; -- Milliers (division par 1000)

    -- Decodage des segments
   process(ones)
begin
    case ones is
        when 0 => segments1 <= "0000001"; -- 0
        when 1 => segments1 <= "1001111"; -- 1
        when 2 => segments1 <= "0010010"; -- 2
        when 3 => segments1 <= "0000110"; -- 3
        when 4 => segments1 <= "1001100"; -- 4
        when 5 => segments1 <= "0100100"; -- 5
        when 6 => segments1 <= "0100000"; -- 6
        when 7 => segments1 <= "0001111"; -- 7
        when 8 => segments1 <= "0000000"; -- 8
        when 9 => segments1 <= "0000100"; -- 9
        when others => segments1 <= "1111111";
    end case;
end process;

process(tens)
begin
    case tens is
        when 0 => segments2 <= "0000001"; -- 0
        when 1 => segments2 <= "1001111"; -- 1
        when 2 => segments2 <= "0010010"; -- 2
        when 3 => segments2 <= "0000110"; -- 3
        when 4 => segments2 <= "1001100"; -- 4
        when 5 => segments2 <= "0100100"; -- 5
        when 6 => segments2 <= "0100000"; -- 6
        when 7 => segments2 <= "0001111"; -- 7
        when 8 => segments2 <= "0000000"; -- 8
        when 9 => segments2 <= "0000100"; -- 9
        when others => segments2 <= "1111111";
    end case;
end process;

process(hundreds)
begin
    case hundreds is
        when 0 => segments3 <= "0000001"; -- 0
        when 1 => segments3 <= "1001111"; -- 1
        when 2 => segments3 <= "0010010"; -- 2
        when 3 => segments3 <= "0000110"; -- 3
        when 4 => segments3 <= "1001100"; -- 4
        when 5 => segments3 <= "0100100"; -- 5
        when 6 => segments3 <= "0100000"; -- 6
        when 7 => segments3 <= "0001111"; -- 7
        when 8 => segments3 <= "0000000"; -- 8
        when 9 => segments3 <= "0000100"; -- 9
        when others => segments3 <= "1111111";
    end case;
end process;

process(thousands)
begin
    case thousands is
        when 0 => segments4 <= "0000001"; -- 0
        when 1 => segments4 <= "1001111"; -- 1
        when 2 => segments4 <= "0010010"; -- 2
        when 3 => segments4 <= "0000110"; -- 3
        when 4 => segments4 <= "1001100"; -- 4
        when 5 => segments4 <= "0100100"; -- 5
        when 6 => segments4 <= "0100000"; -- 6
        when 7 => segments4 <= "0001111"; -- 7
        when 8 => segments4 <= "0000000"; -- 8
        when 9 => segments4 <= "0000100"; -- 9
        when others => segments4 <= "1111111";
    end case;
end process;
    
   segments5 <= (others => '1');-- pour ajouter autres données 
   segments6 <= (others => '1');
   segments7 <= (others => '1');
   segments8 <= (others => '1'); 

    -- Sortie des segments
   

end Behavioral;
