library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use std.env.finish;
entity mux4by1_tb is
end entity mux4by1_tb;

architecture Behavioral of mux4by1_tb is

    component mux4by1
        Port (
            i : in STD_LOGIC_VECTOR(3 downto 0);
            s : in STD_LOGIC_VECTOR(1 downto 0);
            y : out STD_LOGIC
        );
    end component;

    signal i : STD_LOGIC_VECTOR(3 downto 0) := "1010";
    signal s : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal y : STD_LOGIC;

begin

    uut: mux4by1
        port map (
            i => i,
            s => s,
            y => y
        );

    stim_proc: process
    begin
        i <= "1010";
        s <= "00";
        wait for 20 ns;

        s <= "01";
        wait for 20 ns;

        s <= "10";
        wait for 20 ns;

        s <= "11";
        wait for 20 ns;

        wait for 20 ns;
        finish;

    end process;
end architecture Behavioral;
