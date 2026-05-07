library ieee;
use ieee.std_logic_1164.all;

entity mux_4to1 is
    port (
        a, b, c, d : in  std_logic;
        sel        : in  std_logic_vector(1 downto 0);
        y          : out std_logic
    );
end entity mux_4to1;

architecture structural of mux_4to1 is
    component and_gate is port(a, b: in std_logic; y: out std_logic); end component;
    component or_gate is port(a, b: in std_logic; y: out std_logic); end component;
    component not_gate is port(a: in std_logic; y: out std_logic); end component;
    
    signal not_sel0, not_sel1 : std_logic;
    signal and0_out, and1_out, and2_out, and3_out : std_logic;
    signal or0_out, or1_out : std_logic;
begin
    -- Invert select signals
    NOT0: not_gate port map(a => sel(0), y => not_sel0);
    NOT1: not_gate port map(a => sel(1), y => not_sel1);
    
    -- AND gates for each input path
    AND0: and_gate port map(a => a,       b => not_sel1 and not_sel0, y => and0_out);
    AND1: and_gate port map(a => b,       b => not_sel1 and sel(0),    y => and1_out);
    AND2: and_gate port map(a => c,       b => sel(1) and not_sel0,    y => and2_out);
    AND3: and_gate port map(a => d,       b => sel(1) and sel(0),      y => and3_out);
    
    -- OR gates to combine results
    OR0: or_gate port map(a => and0_out, b => and1_out, y => or0_out);
    OR1: or_gate port map(a => and2_out, b => and3_out, y => or1_out);
    OR2: or_gate port map(a => or0_out,  b => or1_out,  y => y);
end architecture structural;