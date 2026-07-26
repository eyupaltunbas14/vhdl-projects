
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is

Port (

       a_i : in STD_LOGIC;
       b_i : in STD_LOGIC;
       elde_i : in STD_LOGIC;
       toplam_o : out STD_LOGIC;
       elde_o : out STD_LOGIC);
       
end full_adder;

architecture Behavioral of full_adder is


    component   half_adder is

Port ( a_i : in STD_LOGIC;
       b_i : in STD_LOGIC;
       toplam_o : out STD_LOGIC;
       elde_o : out STD_LOGIC);
end component  half_adder;

-- SINYALLER
signal ilk_toplam	: std_logic := '0';
signal ilk_elde	: std_logic := '0';
signal ikinci_elde	: std_logic := '0';

begin

ilk_half_adder : half_adder
port map( 
a_i 	=> a_i,
b_i 	=> b_i,
toplam_o => ilk_toplam,
elde_o   => ilk_elde
);

ikinci_half_adder : half_adder
port map( 
a_i 	=> ilk_toplam,
b_i 	=> elde_i,
toplam_o 	=> toplam_o,
elde_o => ikinci_elde
);

elde_o	<= ilk_elde or ikinci_elde;

end Behavioral;
--
