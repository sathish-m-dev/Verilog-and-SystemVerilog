library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity dff_tb is
end dff_tb;
  
architecture behav of dff_tb is
    signal d, clk : std_logic := '0';
    signal q, qn : std_logic;

begin
    uut: entity work.dff
        port map (
            d => d,
            clk => clk,
            q => q,
            qn => qn
        );

    clk <= not clk after 5 ns;

    process
    begin
        d <= '0';
        wait for 10 ns;

        d <= '1';
        wait for 10 ns;

        d <= '0';
        wait for 10 ns;

        d <= '1';
        wait for 10 ns;

        wait;
    end process;
end behav;
