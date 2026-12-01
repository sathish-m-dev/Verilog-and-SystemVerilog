library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
entity accumulator is
    Port (
        clk : in STD_LOGIC;
        rst : in STD_LOGIC;
        en : in STD_LOGIC;
        A : in STD_LOGIC_VECTOR(3 downto 0);
        Y : out STD_LOGIC_VECTOR(3 downto 0);
        CF : out STD_LOGIC
    );
end entity accumulator;

architecture Behavioral of accumulator is
    signal reg_Y : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal reg_CF : STD_LOGIC := '0';

begin
    process(clk, rst)
        variable temp_sum : STD_LOGIC_VECTOR(4 downto 0);
    begin
        if rst = '1' then
            reg_Y <= (others => '0');
            reg_CF <= '0';

        elsif rising_edge(clk) then
            if en = '1' then

                temp_sum := ('0' & A) + ('0' & reg_Y);

                reg_Y <= temp_sum(3 downto 0);
                reg_CF <= temp_sum(4);

            end if;
        end if;

    end process;
    Y <= reg_Y;
    CF <= reg_CF;

end architecture Behavioral;
