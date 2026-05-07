library ieee;
use ieee.std_logic_1164.all;

-- Single-bit AND gate
entity and_gate is
    port (
        a, b : in  std_logic;
        y    : out std_logic
    );
end entity and_gate;

architecture structural of and_gate is
begin
    y <= a and b;
end architecture structural;