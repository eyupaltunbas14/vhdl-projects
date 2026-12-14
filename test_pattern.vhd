library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity test_pattern is
    Port (
        h_count  : in  UNSIGNED(9 downto 0);
        v_count  : in  UNSIGNED(9 downto 0);
        video_on : in  STD_LOGIC;
        sel      : in  STD_LOGIC;                     -- 0: kare, 1: basamak
        y        : out STD_LOGIC_VECTOR(7 downto 0)   -- 8 bit gri seviye (kamera Y cikisi gibi)
    );
end test_pattern;

architecture Behavioral of test_pattern is
begin

    process(h_count, v_count, video_on, sel)
        variable x  : integer range 0 to 1023;
        variable yy : integer range 0 to 1023;
    begin
        x  := to_integer(h_count);
        yy := to_integer(v_count);

        if video_on = '0' then
            y <= x"00";

        elsif sel = '0' then
            -- Koyu arka plan üzerinde parlak bir kare
            -- Kenarlar: x = 220, x = 420, y = 160, y = 320
            if x >= 220 and x < 420 and yy >= 160 and yy < 320 then
                y <= x"E0";
            else
                y <= x"20";
            end if;

        else
            -- Üç dikey bant: kenarlar x = 213 ve x = 427
            if x < 213 then
                y <= x"30";
            elsif x < 427 then
                y <= x"90";
            else
                y <= x"E0";
            end if;
        end if;
    end process;

end Behavioral;
