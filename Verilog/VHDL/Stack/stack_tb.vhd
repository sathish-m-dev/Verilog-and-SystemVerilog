library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity tb is
    generic (
        DEPTH_BIT : integer := 3
    );
end tb;

architecture Behavioral of tb is

    signal clk, rstn, en, push, pop : std_logic := '0';

    signal push_data, pop_data :
        std_logic_vector(3 downto 0);

    signal full, empty : std_logic;

    signal pop_data_h :
        std_logic_vector(6 downto 0);

    signal digit_en :
        std_logic_vector(3 downto 0);

begin

    DUT: entity work.stack
        generic map (
            DEPTH_BIT => DEPTH_BIT,
            COUNT_DEB => 5
        )
        port map (
            clk => clk,
            rstn => rstn,
            en => en,
            push => push,
            pop => pop,
            push_data => push_data,
            pop_data => pop_data,
            full => full,
            empty => empty,
            pop_data_h => pop_data_h,
            digit_en => digit_en
        );

    clk <= not clk after 5 ns;

    process
    begin

        -- Initialize
        push_data <= (others => '0');
        rstn <= '0';
        en <= '0';

        wait for 100 ns;

        -- Release reset
        rstn <= '1';
        wait for 100 ns;

        en <= '1';
        wait for 50 ns;

        -- PUSH operation
        for i in 8 to 15 loop

            push_data <= std_logic_vector(to_unsigned(i, 4));
            push <= '1';

            wait for 100 ns;

            push <= '0';

            wait for 100 ns;

        end loop;

        wait for 100 ns;

        assert full = '1'
            report "Stack FULL condition verified"
            severity note;

        -- POP operation
        for i in 0 to 7 loop

            pop <= '1';

            wait for 100 ns;

            pop <= '0';

            wait for 100 ns;

        end loop;

        wait for 100 ns;

        assert empty = '1'
            report "Stack EMPTY condition verified"
            severity note;

        assert false
            report "SIMULATION FINISHED"
            severity note;

        wait;

    end process;
end Behavioral;
