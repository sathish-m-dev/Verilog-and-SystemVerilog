library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity dff is
    port (
        d, clk : in std_logic;
        q, qn : out std_logic
    );
end dff;
architecture behav of dff is
    signal temp : std_logic := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            temp <= d;
        end if;
    end process;
    q <= temp;
    qn <= not temp;
end behav;
