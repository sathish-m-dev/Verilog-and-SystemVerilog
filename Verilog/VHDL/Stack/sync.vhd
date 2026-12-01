library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sync is
    port (
        clk, rstn, en, rd : in std_logic;
        rd_sync : out std_logic
    );
end sync;

architecture Behavioral of sync is

    signal sync_ff1 : std_logic := '0';
    signal sync_ff2 : std_logic := '0';

begin

    process(clk, rstn)
    begin
        if rstn = '0' then
            sync_ff1 <= '0';
            sync_ff2 <= '0';

        elsif rising_edge(clk) then
            if en = '1' then
                sync_ff1 <= rd;
                sync_ff2 <= sync_ff1;
            end if;
        end if;
    end process;

    rd_sync <= sync_ff2;
end Behavioral;
