library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fadder_dataflow is
    Port (
        a, b, c : IN STD_LOGIC;
        sum, carry : OUT STD_LOGIC
    );
end fadder_dataflow;

architecture Dataflow of fadder_dataflow is begin

    sum <= a xor b xor c;
    carry <= (a and b) or
             (b and c) or
             (c and a);

end Dataflow;
