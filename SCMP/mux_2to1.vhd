library ieee;
use ieee.std_logic_1164.all;

-- Single-bit 2-to-1 MUX (built from basic gates)
entity mux_2to1 is
    port (
        a, b, sel : in  std_logic;
        y         : out std_logic
    );
end entity mux_2to1;

architecture structural of mux_2to1 is
    component and_gate is port(a, b: in std_logic; y: out std_logic); end component;
    component or_gate is port(a, b: in std_logic; y: out std_logic); end component;
    component not_gate is port(a: in std_logic; y: out std_logic); end component;
    
    signal not_sel, and1_out, and2_out : std_logic;
begin
    NOT1: not_gate port map(a => sel, y => not_sel);
    AND1: and_gate port map(a => a, b => not_sel, y => and1_out);
    AND2: and_gate port map(a => b, b => sel, y => and2_out);
    OR1: or_gate port map(a => and1_out, b => and2_out, y => y);
end architecture structural;