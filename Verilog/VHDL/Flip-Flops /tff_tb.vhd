library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tff_tb is
end tff_tb;

architecture behav of tff_tb is
    signal t, clk : std_logic := '0';
    signal q, qn : std_logic;
begin

    uut: entity work.tff
        port map (
            t => t,
            clk => clk,
            q => q,
            qn => qn
        );

    clk <= not clk after 5 ns;
    process
    begin

        t <= '0';
        wait for 20 ns;

        t <= '1';
        wait for 40 ns;

        t <= '0';
        wait for 20 ns;

        t <= '1';
        wait for 40 ns;

        wait;
    end process;
end behav;

