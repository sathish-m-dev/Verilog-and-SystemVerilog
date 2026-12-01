library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity jkff_tb is
end jkff_tb;

architecture behav of jkff_tb is
    signal j, k, clk : std_logic := '0';
    signal q, qn : std_logic;
begin
    uut: entity work.jkff
        port map (
            j => j,
            k => k,
            clk => clk,
            q => q,
            qn => qn
        );

    clk <= not clk after 5 ns;
    process
    begin

        j <= '0'; k <= '0';
        wait for 20 ns;

        j <= '1'; k <= '0';
        wait for 20 ns;

        j <= '0'; k <= '1';
        wait for 20 ns;

        j <= '1'; k <= '1';
        wait for 20 ns;

        wait;
    end process;
end behav;
