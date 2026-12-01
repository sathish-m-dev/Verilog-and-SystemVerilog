library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity srff is
    port (
        r, s : in std_logic;
        y : out std_logic
    );
end srff;
architecture Behavioral of srff is
begin
    process(r, s)
        variable temp : std_logic;
    begin
        case std_logic_vector'(r & s) is

            when "01" =>
                temp := '1';

            when "10" =>
                temp := '0';

            when "11" =>
                temp := 'X';

            when others =>
                null;

        end case;

        y <= temp;

    end process;
end Behavioral;
