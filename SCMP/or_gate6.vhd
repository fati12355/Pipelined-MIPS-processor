library ieee;
use ieee.std_logic_1164.all;

-- Single-bit AND gate
entity or_gate6 is
    port (
        a, b, c, d, e, f : in  std_logic;
        y    : out std_logic
    );
end entity or_gate6;

architecture structural of or_gate6 is
begin
    y <= a or b or c or d or f or e;
end architecture structural;