library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use std.env.finish;
entity accumulator_tb is
end entity accumulator_tb;

architecture Behavioral of accumulator_tb is

    component accumulator
        Port (
            clk : in STD_LOGIC;
            rst : in STD_LOGIC;
            en : in STD_LOGIC;
            A : in STD_LOGIC_VECTOR(3 downto 0);
            Y : out STD_LOGIC_VECTOR(3 downto 0);
            CF : out STD_LOGIC
        );
    end component;

    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '0';
    signal en : STD_LOGIC := '0';
    signal A : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal Y : STD_LOGIC_VECTOR(3 downto 0);
    signal CF : STD_LOGIC;

    constant CLK_PERIOD : time := 10 ns;

begin

    uut: accumulator
        port map (
            clk => clk,
            rst => rst,
            en => en,
            A => A,
            Y => Y,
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
        rst <= '1';
        en <= '0';
        A <= "0000";
        wait for CLK_PERIOD * 2;

        rst <= '0';
        wait for CLK_PERIOD;

        en <= '1';
        A <= "0101";
        wait for CLK_PERIOD;

        en <= '0';
        A <= "0011";
        wait for CLK_PERIOD;

        en <= '1';
        wait for CLK_PERIOD;

        A <= "1010";
        wait for CLK_PERIOD;

        rst <= '1';
        wait for CLK_PERIOD;

        rst <= '0';
        en <= '1';
        A <= "0100";
        wait for CLK_PERIOD;

        finish;

    end process;
end architecture Behavioral;
