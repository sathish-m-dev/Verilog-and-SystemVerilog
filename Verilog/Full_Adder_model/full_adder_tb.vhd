library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_fadder_dataflow is
end tb_fadder_dataflow;

architecture behavior of tb_fadder_dataflow is

    component fadder_dataflow
        port(
            a : IN std_logic;
            b : IN std_logic;
            c : IN std_logic;
            sum : OUT std_logic;
            carry : OUT std_logic
        );
    end component;

    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal c : std_logic := '0';
    signal sum : std_logic;
    signal carry : std_logic;

begin

    uut: fadder_dataflow port map (
        a => a,
        b => b,
        c => c,
        sum => sum,
        carry => carry
    );

    stim_proc: process
    begin
        a <= '0'; b <= '0'; c <= '0'; wait for 100 ns;
        a <= '0'; b <= '0'; c <= '1'; wait for 100 ns;
        a <= '0'; b <= '1'; c <= '0'; wait for 100 ns;
        a <= '0'; b <= '1'; c <= '1'; wait for 100 ns;
        a <= '1'; b <= '0'; c <= '0'; wait for 100 ns;
        a <= '1'; b <= '0'; c <= '1'; wait for 100 ns;
        a <= '1'; b <= '1'; c <= '0'; wait for 100 ns;
        a <= '1'; b <= '1'; c <= '1'; wait for 100 ns;

        wait;
    end process;

end behavior;
