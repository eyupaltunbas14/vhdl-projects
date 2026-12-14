library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_top is
    Port (
        clk      : in  STD_LOGIC;
        btnC     : in  STD_LOGIC;
        sw0      : in  STD_LOGIC;
        vgaRed   : out STD_LOGIC_VECTOR(3 downto 0);
        vgaGreen : out STD_LOGIC_VECTOR(3 downto 0);
        vgaBlue  : out STD_LOGIC_VECTOR(3 downto 0);
        Hsync    : out STD_LOGIC;
        Vsync    : out STD_LOGIC
    );
end vga_top;

architecture Behavioral of vga_top is

    signal h_count  : unsigned(9 downto 0);
    signal v_count  : unsigned(9 downto 0);
    signal video_on : STD_LOGIC;
    signal hs, vs   : STD_LOGIC;
    signal y_s      : STD_LOGIC_VECTOR(7 downto 0);

begin

    u_sync : entity work.vga_sync
        port map (
            clk      => clk,
            reset    => btnC,
            h_count  => h_count,
            v_count  => v_count,
            hsync    => hs,
            vsync    => vs,
            video_on => video_on
        );

    -- Gri seviye kaynagi (kamera gelince bu blok kameranin Y cikisi ile degisecek)
    u_pat : entity work.test_pattern
        port map (
            h_count  => h_count,
            v_count  => v_count,
            video_on => video_on,
            sel      => sw0,
            y        => y_s
        );

    -- 8 bit gri yi  4 bit VGA cikisi (üst 4 bit) dönüyor
    process(clk)
    begin
        if rising_edge(clk) then
            vgaRed   <= y_s(7 downto 4);
            vgaGreen <= y_s(7 downto 4);
            vgaBlue  <= y_s(7 downto 4);
        end if;
    end process;

    Hsync <= hs;
    Vsync <= vs;

end Behavioral;
