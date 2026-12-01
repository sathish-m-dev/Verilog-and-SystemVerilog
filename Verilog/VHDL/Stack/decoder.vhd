library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity decoder is
    port (
        clk, en : in std_logic;
        inp : in std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0);
        digit_en : out std_logic_vector(3 downto 0)
    );
end decoder;
architecture Behavioral of decoder is

begin
    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then

                digit_en <= "1110";
                case inp is
                    when "0000" => seg <= "0000001";
                    when "0001" => seg <= "1001111";
                    when "0010" => seg <= "0010010";
                    when "0011" => seg <= "0000110";
                    when "0100" => seg <= "1001100";
                    when "0101" => seg <= "0100100";
                    when "0110" => seg <= "0100000";
                    when "0111" => seg <= "0001111";
                    when "1000" => seg <= "0000000";
                    when "1001" => seg <= "0000100";
                    when "1010" => seg <= "0001000";
                    when "1011" => seg <= "1100000";
                    when "1100" => seg <= "0110001";
                    when "1101" => seg <= "1000010";
                    when "1110" => seg <= "0110000";
                    when "1111" => seg <= "0111000";

                    when others =>
                        seg <= "1111111";
                end case;

            else
                seg <= "1111111";
                digit_en <= "1111";
            end if;
        end if;
    end process;

end Behavioral;
