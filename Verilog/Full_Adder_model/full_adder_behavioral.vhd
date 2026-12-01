library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fadder_b_source_vhdl is
    Port (
        a, b, c : IN STD_LOGIC;
        sum, carry : OUT STD_LOGIC
    );
end fadder_b_source_vhdl;

architecture Behavioral of fadder_b_source_vhdl is begin

    process(a,b,c)
        variable Temp1, Temp2 : STD_LOGIC;
    begin

        Temp1 := a xor b xor c;

        if (Temp1 = '1') then
            sum <= Temp1;
        else
            sum <= '0';
        end if;

        Temp2 := (a and b) or
                 (b and c) or
                 (c and a);

        if (Temp2 <= '1') then
            carry <= Temp2;
        else
            carry <= '0';
        end if;

    end process;
end Behavioral;
