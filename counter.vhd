library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top is
    generic(
        c_clkfreq : integer := 100_000_000 -- 100 MHz saat frekansi
    );
    port(
        clk     : in std_logic;
        sayac   : out std_logic_vector(7 downto 0) 
    );
end top;

architecture Behavioral of top is
  
    constant c_timer1seclim   : integer := c_clkfreq;

    signal timer              : integer range 0 to c_timer1seclim := 0;
    signal counter_int        : unsigned(7 downto 0) := (others => '0'); 
begin

 
  process(clk)
    begin
        if rising_edge(clk) then
            -- 1 saniye doldu mu ? kontrol
            if timer >= (c_timer1seclim - 1) then
                
               
                if counter_int >= 99 then
                    counter_int <= (others => '0');
                else
                    counter_int <= counter_int + 1;
                end if;
                
                timer <= 0; 
            else
                timer <= timer + 1;
            end if;
        end if;
    end process;

   
    sayac <= std_logic_vector(counter_int);

end Behavioral;
