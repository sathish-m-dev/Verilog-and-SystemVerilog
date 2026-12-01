library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity debounce is
    generic (
        COUNT_MAX : integer := 10_000_000
    );
    port (
        clk, rstn, en, rd_sync : in std_logic;
        rd_deb : out std_logic
    );
end debounce;

architecture Behavioral of debounce is

    signal count : integer range 0 to COUNT_MAX-1 := 0;
    signal stable_state : std_logic := '0';

begin

    process(clk, rstn)
    begin
        if rstn = '0' then
            count <= 0;
            stable_state <= '0';

        elsif rising_edge(clk) then
            if en = '1' then

                if rd_sync = stable_state then
                    count <= 0;

                else
                    if count = COUNT_MAX-1 then
                        stable_state <= rd_sync;
                        count <= 0;
                    else
                        count <= count + 1;
                    end if;
                end if;

            end if;
        end if;
    end process;

    rd_deb <= stable_state;
end Behavioral;
