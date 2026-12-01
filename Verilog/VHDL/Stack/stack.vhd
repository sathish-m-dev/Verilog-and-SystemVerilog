library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
entity stack is
    generic (
        DEPTH_BIT : integer := 3;
        COUNT_DEB : integer := 10_000_000
    );
    port (
        clk, rstn, en, push, pop : in std_logic;
        push_data : in std_logic_vector(3 downto 0);
        pop_data : out std_logic_vector(3 downto 0);
        empty, full : out std_logic;
        pop_data_h : out std_logic_vector(6 downto 0);
        digit_en : out std_logic_vector(3 downto 0)
    );
end stack;
architecture behav of stack is

    signal addr : unsigned(DEPTH_BIT downto 0);

    type array_2d is
        array (0 to 2**DEPTH_BIT-1)
        of std_logic_vector(3 downto 0);

    signal mem : array_2d;
    signal full_t, empty_t : std_logic;

    component sync is
        port (
            clk, rstn, en, rd : in std_logic;
            rd_sync : out std_logic
        );
    end component;

    component debounce is
        generic (COUNT_MAX : integer := COUNT_DEB);
        port (
            clk, rstn, en, rd_sync : in std_logic;
            rd_deb : out std_logic
        );
    end component;

    component edge_detect is
        port (
            clk, rstn, en, rd_deb : in std_logic;
            rd_pulse : out std_logic
        );
    end component;

    component decoder is
        port (
            clk, en : in std_logic;
            inp : in std_logic_vector(3 downto 0);
            seg : out std_logic_vector(6 downto 0);
            digit_en : out std_logic_vector(3 downto 0)
        );
    end component;

    signal push1, push2, push_pulse : std_logic;
    signal pop1, pop2, pop_pulse : std_logic;
    signal pop_data_t : std_logic_vector(3 downto 0);

begin

    SYNC_PUSH: sync port map (
        clk => clk,
        rstn => rstn,
        en => en,
        rd => push,
        rd_sync => push1
    );

    SYNC_POP: sync port map (
        clk => clk,
        rstn => rstn,
        en => en,
        rd => pop,
        rd_sync => pop1
    );

    DEB_PUSH: debounce port map (
        clk => clk,
        rstn => rstn,
        en => en,
        rd_sync => push1,
        rd_deb => push2
    );

    DEB_POP: debounce port map (
        clk => clk,
        rstn => rstn,
        en => en,
        rd_sync => pop1,
        rd_deb => pop2
    );

    EDGE_PUSH: edge_detect port map (
        clk => clk,
        rstn => rstn,
        en => en,
        rd_deb => push2,
        rd_pulse => push_pulse
    );

    EDGE_POP: edge_detect port map (
        clk => clk,
        rstn => rstn,
        en => en,
        rd_deb => pop2,
        rd_pulse => pop_pulse
    );

    process (clk, rstn)
    begin
        if rstn = '0' then
            addr <= (others => '0');

            for i in mem'range loop
                mem(i) <= (others => '0');
            end loop;

            pop_data_t <= (others => '0');

        elsif en = '1' then
            if rising_edge(clk) then

                if (push = '1' and pop = '1'
                    and full_t = '0' and empty_t = '0') then

                    pop_data_t <= push_data;

                else

                    if push_pulse = '1' and full_t = '0' then
                        mem(to_integer(addr)) <= push_data;
                        addr <= addr + 1;
                    end if;

                    if pop_pulse = '1' and empty_t = '0' then
                        addr <= addr - 1;
                        pop_data_t <= mem(to_integer(addr-1));
                        mem(to_integer(addr-1)) <= (others => '0');
                    end if;

                end if;
            end if;
        end if;
    end process;

    full_t <= '1' when
        addr = to_unsigned(2**DEPTH_BIT, DEPTH_BIT+1)
        else '0';

    empty_t <= '1' when addr = 0 else '0';

    full <= full_t;
    empty <= empty_t;

    DECODE: decoder port map (
        clk => clk,
        en => en,
        inp => pop_data_t,
        seg => pop_data_h,
        digit_en => digit_en
    );

    pop_data <= pop_data_t;
end behav;
