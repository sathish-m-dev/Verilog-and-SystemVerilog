library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity srff_tb is
end srff_tb;
architecture behav of srff_tb is
    signal r, s, y : std_logic;
begin
    uut: entity work.srff
        port map (
            r => r,
            s => s,
            y => y
        );
    process
    begin
        r <= '0'; s <= '0';
        wait for 10 ns;

        r <= '0'; s <= '1';
        wait for 10 ns;

        r <= '1'; s <= '0';
        wait for 10 ns;

        r <= '1'; s <= '1';
        wait for 10 ns;

        wait;
    end process;
end behav;
