-- =============================================================
-- Theme preview: VHDL
-- Use "Developer: Inspect Editor Tokens and Scopes" on anything here.
-- =============================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package counter_pkg is
    constant C_WIDTH : integer := 8;
    type state_t is (IDLE, RUN, DONE);
    subtype byte_t is std_logic_vector(7 downto 0);
    function parity(v : std_logic_vector) return std_logic;
end package counter_pkg;

package body counter_pkg is
    function parity(v : std_logic_vector) return std_logic is
        variable p : std_logic := '0';
    begin
        for i in v'range loop
            p := p xor v(i);
        end loop;
        return p;
    end function parity;
end package body counter_pkg;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.counter_pkg.all;

entity counter is
    generic (
        G_MAX : natural := 16#FF#  -- based literal
    );
    port (
        clk    : in  std_logic;
        rst_n  : in  std_logic;
        en     : in  std_logic;
        count  : out unsigned(C_WIDTH - 1 downto 0);
        flag   : buffer std_logic;
        bus_io : inout std_logic_vector(3 downto 0)
    );
end entity counter;

architecture rtl of counter is
    signal cnt   : unsigned(C_WIDTH - 1 downto 0) := (others => '0');
    signal state : state_t := IDLE;
    signal mask  : byte_t  := x"A5";
    signal bits  : std_logic_vector(3 downto 0) := b"1010";
    constant C_DELAY : time := 10 ns;

    component sub_block is
        port (a, b : in std_logic; y : out std_logic);
    end component;
begin

    -- Clocked process with label
    p_count : process (clk, rst_n)
    begin
        if rst_n = '0' then
            cnt   <= (others => '0');
            state <= IDLE;
        elsif rising_edge(clk) then
            case state is
                when IDLE =>
                    if en = '1' then
                        state <= RUN;
                    end if;
                when RUN =>
                    if cnt = to_unsigned(G_MAX, cnt'length) then
                        state <= DONE;
                    else
                        cnt <= cnt + 1;
                    end if;
                when DONE =>
                    state <= IDLE;
                when others =>
                    null;
            end case;
        end if;
    end process p_count;

    count  <= cnt;
    flag   <= parity(std_logic_vector(cnt)) and not en;
    bus_io <= bits when en = '1' else (others => 'Z');

    u_sub : sub_block
        port map (a => en, b => flag, y => open);

    g_loop : for i in 0 to 3 generate
        -- generate body
    end generate g_loop;

    assert G_MAX > 0
        report "G_MAX must be positive"
        severity failure;

end architecture rtl;
