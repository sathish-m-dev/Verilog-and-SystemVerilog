library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity decoder_7_seg is
    generic (
        IS_SIM : boolean := false
    );
    port (
        clk, rstn : in std_logic;
        inp0, inp1 : in std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0);
        digit_en : out std_logic_vector(3 downto 0)
    );
end decoder_7_seg;

architecture Behavioral of decoder_7_seg is

    signal count_reg : unsigned(19 downto 0) := (others => '0');
    signal digit_sel : std_logic := '0';
    signal display_data : std_logic_vector(3 downto 0);

begin
    process(clk, rstn)
    begin
        if rstn = '0' then
            count_reg <= (others => '0');
            digit_sel <= '0';
        elsif rising_edge(clk) then

            if IS_SIM then
                if count_reg(2 downto 0) = "111" then
                    count_reg <= (others => '0');
                    digit_sel <= not digit_sel;
                else
                    count_reg <= count_reg + 1;
                end if;

            else
                if count_reg = 99999 then
                    count_reg <= (others => '0');
                    digit_sel <= not digit_sel;
                else
                    count_reg <= count_reg + 1;
                end if;
            end if;
        end if;
    end process;
          
    process(digit_sel, inp0, inp1)
    begin
        if digit_sel = '0' then
            display_data <= inp0;
            digit_en <= "1110";
        else
            display_data <= inp1;
            digit_en <= "1101";
        end if;
    end process;
          
    process(display_data)
    begin
        case display_data is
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
            when others => seg <= "1111111";
        end case;
    end process;

end Behavioral;
