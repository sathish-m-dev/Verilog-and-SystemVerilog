library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity mux4by1 is
    Port (
        i : in STD_LOGIC_VECTOR(3 downto 0);
        s : in STD_LOGIC_VECTOR(1 downto 0);
        y : out STD_LOGIC
    );
end entity mux4by1;
architecture correct of mux4by1 is
begin

    process(i, s)
        variable muxval : integer;
    begin
        muxval := 0;

        if (s(0) = '1') then
            muxval := muxval + 1;
        end if;

        if (s(1) = '1') then
            muxval := muxval + 2;
        end if;

        case muxval is
            when 0 =>
                y <= i(0) after 10 ns;
            when 1 =>
                y <= i(1) after 10 ns;
            when 2 =>
                y <= i(2) after 10 ns;
            when 3 =>
                y <= i(3) after 10 ns;
            when others =>
                null;
        end case;

    end process;
end architecture correct;
