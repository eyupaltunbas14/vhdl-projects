library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_top is
end tb_top;

architecture Behavioral of tb_top is
    signal tb_clk : STD_LOGIC;
 
begin
  dut : entity work.top
    port map(
       CLK => tb_clk
    );

process
begin
    loop 
        tb_clk <= '0';
        wait for 5 ns ;
        tb_clk <= '1';
        wait for 5 ns ; 
 
    end loop;
end process;
end Behavioral;
