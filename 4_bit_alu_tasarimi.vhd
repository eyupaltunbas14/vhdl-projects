library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dort_bit_alu_tasarimi is
    Port(
        a_i        : in  std_logic_vector(3 downto 0);
        b_i        : in  std_logic_vector(3 downto 0);
        sec        : in  std_logic_vector(2 downto 0);

        sonuc      : out std_logic_vector(3 downto 0);
        carry      : out std_logic;
        zero       : out std_logic;
        overflow   : out std_logic;
        negative   : out std_logic
    );
end dort_bit_alu_tasarimi;

architecture Behavioral of dort_bit_alu_tasarimi is
begin

    process(a_i, b_i, sec)

        variable temp : unsigned(4 downto 0);

    begin

        carry <= '0';
        overflow <= '0';
        negative <= '0';

        case sec is

            when "000" =>

                temp := ('0' & unsigned(a_i)) + ('0' & unsigned(b_i));

                sonuc <= std_logic_vector(temp(3 downto 0));
                carry <= temp(4);

                if temp(3 downto 0) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "001" =>

                temp := ('0' & unsigned(a_i)) - ('0' & unsigned(b_i));

                sonuc <= std_logic_vector(temp(3 downto 0));

                if temp(3 downto 0) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "010" =>

                sonuc <= a_i and b_i;

                if (a_i and b_i) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "011" =>

                sonuc <= a_i or b_i;

                if (a_i or b_i) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "100" =>

                sonuc <= a_i xor b_i;

                if (a_i xor b_i) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "101" =>

                sonuc <= not a_i;

                if (not a_i) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "110" =>

                temp := ('0' & unsigned(a_i)) + 1;

                sonuc <= std_logic_vector(temp(3 downto 0));
                carry <= temp(4);

                if temp(3 downto 0) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when "111" =>

                sonuc <= std_logic_vector(unsigned(a_i) - 1);

                if std_logic_vector(unsigned(a_i) - 1) = "0000" then
                    zero <= '1';
                else
                    zero <= '0';
                end if;

            when others =>

                sonuc <= (others => '0');
                carry <= '0';
                zero <= '1';
                negative <= '0';
                overflow <= '0';

        end case;

    end process;

end Behavioral;