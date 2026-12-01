library IEEE;
use IEEE.std_logic_1164.all;
entity top is
    generic (
        IS_SIM : boolean := false
    );
    port (
        clk, rst : in std_logic;
        a, b : in std_logic_vector(3 downto 0);
        cin : in std_logic;
        y_h : out std_logic_vector(6 downto 0);
        digit_en : out std_logic_vector(3 downto 0)
    );
end top;
architecture struct of top is

    component ripple_add is
        port (
            a, b : in std_logic_vector(3 downto 0);
            cin : in std_logic;
            y : out std_logic_vector(3 downto 0);
            cout : out std_logic
        );
    end component;
    component decoder_7_seg is
        generic (
            IS_SIM : boolean
        );
        port (
            clk, rstn : in std_logic;
            inp0, inp1 : in std_logic_vector(3 downto 0);
            seg : out std_logic_vector(6 downto 0);
            digit_en : out std_logic_vector(3 downto 0)
        );
    end component;

    signal y : std_logic_vector(3 downto 0);
    signal cout : std_logic;
    signal inp_c : std_logic_vector(3 downto 0);
    signal rstn : std_logic;

begin

    rstn <= not rst;

    ADD: ripple_add port map (
        a => a,
        b => b,
        cin => cin,
        y => y,
        cout => cout
    );

    inp_c <= "000" & cout;

    DISP: decoder_7_seg
        generic map (
            IS_SIM => IS_SIM
        )
        port map (
            clk => clk,
            rstn => rstn,
            inp0 => y,
            inp1 => inp_c,
            seg => y_h,
            digit_en => digit_en
        );

end struct;
