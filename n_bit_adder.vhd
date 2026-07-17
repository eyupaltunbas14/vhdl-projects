library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity nbit_adder is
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
end nbit_adder;

architecture Behavioral of nbit_adder is

    -- FULL_ADDER KOMPONENTÝ
    component full_adder is
        port ( 
            a_i      : in std_logic;
            b_i      : in std_logic;
            elde_i   : in std_logic;
            toplam_o : out std_logic;
            elde_o   : out std_logic
        );
    end component;

    -- Elde iletimini saðlayan ara sinyaller (N+1 bitlik zincir)
    signal temp_elde : std_logic_vector (N downto 0) := (others => '0');

begin

    -- Giriþ elde bilgisini zincirin baþýna baðla
    temp_elde(0) <= elde_i;
    
    -- Zincirin sonundaki elde çýkýþýný ana çýkýþa baðla
    elde_o <= temp_elde(N);

    -- N adet Full Adder'ý birbirine baðlayan döngü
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

end Behavioral;