library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_dort_bit_alu_tasarimi is
end tb_dort_bit_alu_tasarimi;

architecture Behavioral of tb_dort_bit_alu_tasarimi is

    signal a_i      : std_logic_vector(3 downto 0);
    signal b_i      : std_logic_vector(3 downto 0);
    signal sec      : std_logic_vector(2 downto 0);

    signal sonuc    : std_logic_vector(3 downto 0);
    signal carry    : std_logic;
    signal zero     : std_logic;
    signal overflow : std_logic;
    signal negative : std_logic;

begin

    DUT : entity work.dort_bit_alu_tasarimi
        port map(
            a_i      => a_i,
            b_i      => b_i,
            sec      => sec,
            sonuc    => sonuc,
            carry    => carry,
            zero     => zero,
            overflow => overflow,
            negative => negative
        );

    stimulus : process
    begin

        -- TOPLAMA
        a_i <= "0011";
        b_i <= "0010";
        sec <= "000";
        wait for 10 ns;

        -- TOPLAMA + CARRY
        a_i <= "1111";
        b_i <= "0001";
        sec <= "000";
        wait for 10 ns;

        -- ÇIKARMA
        a_i <= "0101";
        b_i <= "0011";
        sec <= "001";
        wait for 10 ns;

        -- AND
        a_i <= "1010";
        b_i <= "1100";
        sec <= "010";
        wait for 10 ns;

        -- OR
        a_i <= "1010";
        b_i <= "0101";
        sec <= "011";
        wait for 10 ns;

        -- XOR
        a_i <= "1010";
        b_i <= "1100";
        sec <= "100";
        wait for 10 ns;

        -- NOT
        a_i <= "1010";
        b_i <= "0000";
        sec <= "101";
        wait for 10 ns;

        -- A+1
        a_i <= "0011";
        b_i <= "0000";
        sec <= "110";
        wait for 10 ns;

        -- A+1 + CARRY
        a_i <= "1111";
        b_i <= "0000";
        sec <= "110";
        wait for 10 ns;

        -- A-1
        a_i <= "0100";
        b_i <= "0000";
        sec <= "111";
        wait for 10 ns;

        -- ZERO FLAG TEST
        a_i <= "0101";
        b_i <= "0101";
        sec <= "100";
        wait for 10 ns;

        wait;

    end process;

end Behavioral;