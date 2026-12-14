library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_sync is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;

        h_count   : out UNSIGNED(9 downto 0); --O anki piksel ve satir konumlari
        v_count   : out UNSIGNED(9 downto 0); --O anki piksel ve satir konumlari

        hsync     : out STD_LOGIC; -- VGA senkron sinyalleri.
        vsync     : out STD_LOGIC; -- VGA senkron sinyalleri.
        video_on  : out STD_LOGIC  -- Ekranin görünür alaninda olup olmadiğini gosterir
    );
end vga_sync;

architecture Behavioral of vga_sync is

    signal pixel_div : integer range 0 to 3 := 0; -- 0 dan 3 e sayiyor ,100 MHz i 25 e indirmek icin

    signal h_cnt : integer range 0 to 799 := 0; -- 0-799 arasi yatay sayac. Toplam 800 piksel.
    signal v_cnt : integer range 0 to 524 := 0; -- 0-524 arasi dikey sayac. Toplam 525 satir

begin

    -- Pixel clock enable: 100 MHz / 4 = 25 MHz

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                pixel_div <= 0;
                h_cnt <= 0;
                v_cnt <= 0;

            else
                if pixel_div = 3 then

                    pixel_div <= 0;

                    if h_cnt = 799 then
                        h_cnt <= 0;

                        if v_cnt = 524 then
                            v_cnt <= 0;
                        else
                            v_cnt <= v_cnt + 1;
                        end if;

                    else
                        h_cnt <= h_cnt + 1;
                    end if;

                else
                    pixel_div <= pixel_div + 1;
                end if;
            end if;
        end if;
    end process;


    -- sayaç çýkýþlarý

    h_count <= to_unsigned(h_cnt, 10);
    v_count <= to_unsigned(v_cnt, 10);


    -- yatay senkronizasyon (eksi polarite)

    hsync <= '0' when (h_cnt >= 656 and h_cnt < 752)
             else '1';


    -- dikey senkron (eksi polarite)

    vsync <= '0' when (v_cnt >= 490 and v_cnt < 492)
             else '1';


    -- görünen ekran

    video_on <= '1' when (h_cnt < 640 and v_cnt < 480)
                else '0';

end Behavioral;
