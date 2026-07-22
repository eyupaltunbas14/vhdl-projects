library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_top is
end tb_top;

architecture Behavioral of tb_top is

component top is
generic (
    N : integer := 8
);
port (
    SW   : in  std_logic_vector(15 downto 0);
    BTNL : in  std_logic;
    LED  : out std_logic_vector(8 downto 0)
);
end component;

constant N : integer := 8;

signal SW   : std_logic_vector(15 downto 0) := (others => '0');
signal BTNL : std_logic := '0';
signal LED  : std_logic_vector(8 downto 0);

begin

DUT : top
generic map (
    N => N
)
port map (
    SW   => SW,
    BTNL => BTNL,
    LED  => LED
);

STIMULI : process
begin

    -- Test 1
    SW   <= x"0000";
    BTNL <= '0';
    wait for 20 ns;

    -- Test 2
    SW   <= x"1234";
    BTNL <= '1';
    wait for 20 ns;

    -- Artan deðerler
    for i in 0 to 255 loop
        SW(7 downto 0)  <= SW(7 downto 0) + 1;
        SW(15 downto 8) <= SW(15 downto 8) + 2;
        BTNL <= not BTNL;
        wait for 20 ns;
    end loop;

    -- Azalan deðerler
    for i in 0 to 255 loop
        SW(7 downto 0)  <= SW(7 downto 0) - 1;
        SW(15 downto 8) <= SW(15 downto 8) - 2;
        BTNL <= not BTNL;
        wait for 20 ns;
    end loop;

    assert false
        report "SIM DONE"
        severity failure;

end process;

end Behavioral;
