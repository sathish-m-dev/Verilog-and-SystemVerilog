library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity ripple_add is
    port (
        a, b : in std_logic_vector(3 downto 0);
        cin : in std_logic;
        y : out std_logic_vector(3 downto 0);
        cout : out std_logic
    );
end ripple_add;

architecture Behavioral of ripple_add is

    signal c : std_logic_vector(4 downto 0);

begin

    c(0) <= cin;
    GEN_ADDER: for i in 0 to 3 generate

        y(i) <= a(i) xor b(i) xor c(i);

        c(i+1) <= (a(i) and b(i)) or
                  (a(i) and c(i)) or
                  (b(i) and c(i));

    end generate;
    cout <= c(4);
end Behavioral;
