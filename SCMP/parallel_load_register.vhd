library ieee;
use ieee.std_logic_1164.all;

entity parallel_load_register is
    generic (
        N : positive := 8
    );
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        load     : in  std_logic;  -- 1 = load data_in, 0 = hold
        data_in  : in  std_logic_vector(N-1 downto 0);
        data_out : out std_logic_vector(N-1 downto 0)
    );
end entity parallel_load_register;

architecture structural of parallel_load_register is

    -- Component Declaration for D Flip-Flop
    component dFlipFlop is
        port (
            clk   : in  std_logic;
            reset : in  std_logic;
            d     : in  std_logic;
            q     : out std_logic
        );
    end component;

    -- Component Declaration for 2-to-1 Mux
    component mux_2to1 is
        port (
            a   : in  std_logic;
            b   : in  std_logic;
            sel : in  std_logic;
            y   : out std_logic
        );
    end component;

    -- Internal Signals
    signal d_inputs  : std_logic_vector(N-1 downto 0);
    signal q_outputs : std_logic_vector(N-1 downto 0);

begin

    ------------------------------------------------------------------
    -- MUX Generation: logic is now correctly mapped to ports
    ------------------------------------------------------------------
    GEN_MUX: for i in 0 to N-1 generate
        MUX_INST: mux_2to1
            port map(
                a   => q_outputs(i), -- Selected when sel = 0 (HOLD current value)
                b   => data_in(i),   -- Selected when sel = 1 (LOAD new data)
                sel => load,
                y   => d_inputs(i)
            );
    end generate GEN_MUX;

    ------------------------------------------------------------------
    -- D Flip-Flop Generation
    ------------------------------------------------------------------
    GEN_FF: for i in 0 to N-1 generate
        DFF_INST: dFlipFlop
            port map (
                clk   => clk,
                reset => reset,
                d     => d_inputs(i),
                q     => q_outputs(i)
            );
    end generate GEN_FF;

    -- Drive the output port with internal register values
    data_out <= q_outputs;

end architecture structural;