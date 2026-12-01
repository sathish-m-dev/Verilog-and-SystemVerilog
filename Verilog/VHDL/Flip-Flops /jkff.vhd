library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity jkff is
    port (
        j, k, clk : in std_logic;
        q, qn : out std_logic
    );
end jkff;

architecture behav of jkff is
    signal temp : std_logic := '0';
begin

    process(clk)
    begin
        if rising_edge(clk) then
            case j & k is

                when "00" =>
                    temp <= temp;

                when "01" =>
                    temp <= '0';

                when "10" =>
                    temp <= '1';

                when "11" =>
                    temp <= not temp;

                when others =>
                    temp <= temp;
            end case;
        end if;
    end process;

    q <= temp;
    qn <= not temp;

end behav;
