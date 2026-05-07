library ieee;
use ieee.std_logic_1164.all;

entity Nbits_left_shift_register_X_steps is
    generic (
        N : positive := 8;
		  X : positive :=2
    );
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        load     : in  std_logic;  -- 1 = load data_in
        shift    : in  std_logic;  -- 1 = shift left
        data_in  : in  std_logic_vector(N-1 downto 0);
        data_out : out std_logic_vector(N-1 downto 0);
        zero     : out std_logic
    );
end entity Nbits_left_shift_register_X_steps;

architecture structural of Nbits_left_shift_register_X_steps is

    component dFlipFlop is
        port (
            clk   : in  std_logic;
            reset : in  std_logic;
            d     : in  std_logic;
            q     : out std_logic
        );
    end component;

    component mux_2to1 is
        port (
            a   : in  std_logic; -- Selected when sel = 0
            b   : in  std_logic; -- Selected when sel = 1
            sel : in  std_logic;
            y   : out std_logic
        );
    end component;

    -- Internal signals
    signal q_outputs      : std_logic_vector(N-1 downto 0);
    signal shift_or_hold  : std_logic_vector(N-1 downto 0);
    signal d_inputs       : std_logic_vector(N-1 downto 0);

begin

    ------------------------------------------------------------------
    -- Level 1: SHIFT vs HOLD
    -- If shift='1', we take the neighbor (or '0' for LSB).
    -- If shift='0', we keep the current q_output (hold).
    ------------------------------------------------------------------
    GEN_LEVEL1: for i in 0 to N-1 generate
        LSB: if i < X generate
            MUX_S_H_0: mux_2to1
                port map(a => q_outputs(i), b => '0', sel => shift, y => shift_or_hold(i));
        end generate LSB;
        
        OTHER_BITS: if i >= X generate
            MUX_S_H_i: mux_2to1
                port map(a => q_outputs(i), b => q_outputs(i-X), sel => shift, y => shift_or_hold(i));
        end generate OTHER_BITS;
    end generate GEN_LEVEL1;

    ------------------------------------------------------------------
    -- Level 2: LOAD vs (Result of Level 1)
    -- This gives LOAD higher priority than SHIFT.
    -- If load='1', we take data_in.
    -- If load='0', we take whatever came out of the shift/hold mux.
    ------------------------------------------------------------------
    GEN_LEVEL2: for i in 0 to N-1 generate
        MUX_L_S: mux_2to1
            port map(a => shift_or_hold(i), b => data_in(i), sel => load, y => d_inputs(i));
    end generate GEN_LEVEL2;

    ------------------------------------------------------------------
    -- D FLIP-FLOPS
    -- Reset is handled internally by the component.
    ------------------------------------------------------------------
    GEN_FF: for i in 0 to N-1 generate
        DFF: dFlipFlop
            port map (
                clk   => clk,
                reset => reset,
                d     => d_inputs(i),
                q     => q_outputs(i)
            );
    end generate GEN_FF;

    -- Output assignments
    data_out <= q_outputs;
    zero     <= '1' when q_outputs = (N-1 downto 0 => '0') else '0';

end architecture structural;