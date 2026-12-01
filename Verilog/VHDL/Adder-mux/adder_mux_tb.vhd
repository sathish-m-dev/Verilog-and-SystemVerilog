library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use std.env.finish;

entity adder_mux_tb is
end entity adder_mux_tb;

architecture Behavioral of adder_mux_tb is

    component adder_mux
        Port (
            clk : in STD_LOGIC;
            rst_n : in STD_LOGIC;
            en : in STD_LOGIC;
            sel : in STD_LOGIC;
            a : in STD_LOGIC_VECTOR(3 downto 0);
            c : in STD_LOGIC_VECTOR(3 downto 0);
            y : out STD_LOGIC_VECTOR(3 downto 0);
            CF : out STD_LOGIC
        );
    end component;

    signal clk : STD_LOGIC := '0';
    signal rst_n : STD_LOGIC := '0';
    signal en : STD_LOGIC := '0';
    signal sel : STD_LOGIC := '0';

    signal a : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal c : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');

    signal y : STD_LOGIC_VECTOR(3 downto 0);
    signal CF : STD_LOGIC;

    constant CLK_PERIOD : time := 10 ns;

begin

    uut: adder_mux
        port map (
            clk => clk,
            rst_n => rst_n,
            en => en,
            sel => sel,
            a => a,
            c => c,
            y => y,
            CF => CF
        );

    clk_process : process
    begin
        if now < 100 ns then
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        else
            wait;
        end if;
    end process;

    stim_proc: process
    begin

        rst_n <= '0';
        en <= '0';
        sel <= '0';
        a <= "0011";
        c <= "0010";
        wait for 15 ns;

        rst_n <= '1';
        wait for 5 ns;

        en <= '1';
        sel <= '0';
        a <= "0011";
        c <= "0010";
        wait for CLK_PERIOD;

        en <= '0';
        sel <= '1';
        c <= "0100";
        wait for CLK_PERIOD;

        en <= '1';
        wait for CLK_PERIOD;

        c <= "1000";
        wait for CLK_PERIOD;

        wait for 5 ns;
        rst_n <= '0';
        wait for 10 ns;

        rst_n <= '1';
        sel <= '0';
        a <= "0100";
        c <= "0010";
        wait for 15 ns;

        wait for 10 ns;
        finish;

    end process;
end architecture Behavioral;
