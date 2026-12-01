library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity full_adder is
    port(
        A   : in std_logic;
        B   : in std_logic;
        Cin : in std_logic;
        Sum : out std_logic;
        Cout : out std_logic
    );
end full_adder;

architecture Gate_Level of full_adder is

    signal x1 : std_logic;
    signal a1 : std_logic;
    signal a2 : std_logic;
    signal a3 : std_logic;

begin

    x1 <= A XOR B;
    Sum <= x1 XOR Cin;
    a1 <= A AND B;
    a2 <= B AND Cin;
    a3 <= A AND Cin;

    Cout <= a1 OR a2 OR a3;

end Gate_Level;
