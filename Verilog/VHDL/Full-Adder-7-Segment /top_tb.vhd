library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_tb is
end top_tb;
architecture Behavioral of top_tb is

    signal clk : std_logic := '0';
    signal rst : std_logic := '1';

    signal a, b : std_logic_vector(3 downto 0);
    signal cin : std_logic;

    signal y_h : std_logic_vector(6 downto 0);
    signal digit_en : std_logic_vector(3 downto 0);

    signal sum_check : std_logic_vector(3 downto 0);
    signal carry_check : std_logic;

begin
  clk <= not clk after 5 ns;
DUT: entity work.top
        generic map (
            IS_SIM => true
        )
        port map (
            clk => clk,
            rst => rst,
            a => a,
            b => b,
            cin => cin,
            y_h => y_h,
            digit_en => digit_en
        );
  ADD_TEST: entity work.ripple_add
        port map (
            a => a,
            b => b,
            cin => cin,
            y => sum_check,
            cout => carry_check
        );

    process
    begin

        rst <= '1';
        a <= "0000";
        b <= "0000";
        cin <= '0';
        wait for 20 ns;
        rst <= '0';

        -- Test 1: 3 + 2 = 5
        a <= "0011";
        b <= "0010";
        cin <= '0';
        wait for 20 ns;

        assert sum_check = "0101" and carry_check = '0'
            report "Test 1 Failed"
            severity error;

        -- Test 2: 7 + 8 = 15
        a <= "0111";
        b <= "1000";
        cin <= '0';
        wait for 20 ns;

        assert sum_check = "1111" and carry_check = '0'
            report "Test 2 Failed"
            severity error;

        -- Test 3: 15 + 1 = 16
        a <= "1111";
        b <= "0000";
        cin <= '1';
        wait for 20 ns;
        assert sum_check = "0000" and carry_check = '1'
            report "Test 3 Failed"
            severity error;

        report "All adder tests completed successfully"
            severity note;

        wait;
    end process;
end Behavioral;
