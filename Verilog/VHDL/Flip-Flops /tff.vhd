library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tff is
    port (
        t, clk : in std_logic;
        q, qn : out std_logic
    );
end tff;
  
architecture behav of tff is
    signal temp : std_logic := '0';
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if t = '1' then
                temp <= not temp;
            else
                temp <= temp;
            end if;

        end if;
    end process;

    q <= temp;
    qn <= not temp;

end behav;
