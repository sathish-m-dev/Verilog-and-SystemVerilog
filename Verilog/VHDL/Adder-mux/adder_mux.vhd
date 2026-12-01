library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity adder_mux is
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
end entity adder_mux;

architecture Behavioral of adder_mux is

    signal reg_y : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal reg_CF : STD_LOGIC := '0';

begin

    process(clk, rst_n)
        variable mux_out : STD_LOGIC_VECTOR(3 downto 0);
        variable temp_sum : STD_LOGIC_VECTOR(4 downto 0);
    begin

        if rst_n = '0' then
            reg_y <= (others => '0');
            reg_CF <= '0';

        elsif rising_edge(clk) then
            if en = '1' then

                if sel = '0' then
                    mux_out := a;
                else
                    mux_out := reg_y;
                end if;

                temp_sum := ('0' & mux_out) + ('0' & c);

                reg_y <= temp_sum(3 downto 0);
                reg_CF <= temp_sum(4);

            end if;
        end if;

    end process;

    y <= reg_y;
    CF <= reg_CF;

end architecture Behavioral;
