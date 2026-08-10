library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_debounce is
end tb_debounce;

architecture Behavioral of tb_debounce is

    -- Test edilecek sinyaller
    signal clk     : std_logic := '0';
    signal signal_i : std_logic := '0';
    signal signal_o : std_logic;

begin

   
    -- CLOCK 10 MHz clock
    -- Periyot = 100 ns
    clk <= not clk after 50 ns;


 
    -- DEBOUNCE DEVRE 
    DUT : entity work.debounce
        generic map (
            c_clkfreq => 10_000_000,
            c_debtime => 1_000_000,
            c_initval => '0'
        )
        port map (
            clk      => clk,
            signal_i => signal_i,
            signal_o => signal_o
        );

    process
    begin

        -- Baþlangýçta giriþ 0
        signal_i <= '0';
        wait for 500 ns;

        -- 1. TEST:
        -- giris 1 ve sabit kalir
        -- cikis yaklasik debounce süresinde 1 olmali
        ------------------------------------------------------------

        signal_i <= '1';

        wait for 2 us;


  
        -- 2. TEST:
        -- giriste kisa süre bounce olusturdum


        signal_i <= '0';
        wait for 100 ns;

        signal_i <= '1';
        wait for 100 ns;

        signal_i <= '0';
        wait for 100 ns;

        signal_i <= '1';

        -- Son 1'in bir süre sabit kalmasini beklesin
        wait for 2 us;

        -- 3. TEST:
        -- 1 -> 0 gecisi


        signal_i <= '0';

        wait for 2 us;

        -- Simulasyon sonu

        wait;

    end process;

end Behavioral;