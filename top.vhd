library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top is
    Port (
        CLK  : in  STD_LOGIC;
        TEST : out STD_LOGIC
    );
end top;

architecture Behavioral of top is

    signal A        : STD_LOGIC;
    signal B        : STD_LOGIC;
    signal beklenen : STD_LOGIC;
    signal gercek   : STD_LOGIC;
    signal test_i   : STD_LOGIC;

begin

    tpg : entity work.test_pattern_generator
        port map(
            A        => A,
            B        => B,
            beklenen => beklenen,
            CLK      => CLK
        );

    ad : entity work.and_dut
        port map(
            A => A,
            B => B,
            C => gercek
        );

    rc : entity work.response_checker
        port map(
            beklenen => beklenen,
            gercek   => gercek,
            test     => test_i
        );

    -- Response Checker sonucunu top-level çýkýþýna aktar
    TEST <= test_i;

end Behavioral;