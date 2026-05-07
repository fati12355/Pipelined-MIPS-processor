library ieee;
use ieee.std_logic_1164.all;

-- Single-bit OR gate
entity or_gate is
    port (
        a, b : in  std_logic;
        y    : out std_logic
    );
end entity or_gate;

architecture structural of or_gate is
begin
    y <= a or b;
end architecture structural;

