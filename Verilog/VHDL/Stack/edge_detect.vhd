library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity edge_detect is
    port (
        clk, rstn, en, rd_deb : in std_logic;
        rd_pulse : out std_logic
    );
end edge_detect;

architecture Behavioral of edge_detect is

    signal rd_prev : std_logic := '0';

begin

    process(clk, rstn)
    begin
        if rstn = '0' then
            rd_prev <= '0';
            rd_pulse <= '0';

        elsif rising_edge(clk) then
            if en = '1' then
                if rd_deb = '1' and rd_prev = '0' then
                    rd_pulse <= '1';
                else
                    rd_pulse <= '0';
                end if;

                rd_prev <= rd_deb;
            else
                rd_pulse <= '0';
            end if;
        end if;
    end process;

end Behavioral;
