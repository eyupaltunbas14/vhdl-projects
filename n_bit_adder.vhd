library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity n_bit_adder is
    generic (
        N : integer := 4
    ); 
    port (
        a_i      : in std_logic_vector (N-1 downto 0);
        b_i      : in std_logic_vector (N-1 downto 0);
        elde_i   : in std_logic;
        toplam_o : out std_logic_vector (N-1 downto 0);
        elde_o   : out std_logic
    );
end n_bit_adder;

architecture Behavioral of n_bit_adder is


    component full_adder is
        port ( 
            a_i      : in std_logic;
            b_i      : in std_logic;
            elde_i   : in std_logic;
            toplam_o : out std_logic;
            elde_o   : out std_logic
        );
    end component;


    signal temp_elde : std_logic_vector (N downto 0) := (others => '0');

begin

   
    temp_elde(0) <= elde_i;
    
 
    elde_o <= temp_elde(N);

    -- n adet full adderi baglayan döngü
    FULL_ADDER_GEN: for k in 0 to N-1 generate
        full_adder_k : full_adder
        port map( 
            a_i      => a_i(k),
            b_i      => b_i(k),
            elde_i   => temp_elde(k),
            toplam_o => toplam_o(k),
            elde_o   => temp_elde(k+1)
        );
    end generate;

end architecture Behavioral;