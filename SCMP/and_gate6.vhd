library ieee;
use ieee.std_logic_1164.all;

-- Single-bit AND gate
entity and_gate6 is
    port (
        a, b, c, d, e, f : in  std_logic;
        y    : out std_logic
    );
end entity and_gate6;

architecture structural of and_gate6 is
begin
    y <= a and b and c and d and f and e;
end architecture structural;