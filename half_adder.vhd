
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity half_adder is

Port ( a_i : in STD_LOGIC;
       b_i : in STD_LOGIC;
       toplam_o : out STD_LOGIC;
       elde_o : out STD_LOGIC);
end half_adder;

architecture Behavioral of half_adder is

begin

toplam_0 <= a_i xor b_i;
elde_o <= a_i and b_i;


end Behavioral;
