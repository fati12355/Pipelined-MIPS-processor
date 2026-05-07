library ieee;
use ieee.std_logic_1164.all;

-- Single-bit NOT gate
entity not_gate is
    port (
        a : in  std_logic;
        y : out std_logic
    );
end entity not_gate;

architecture structural of not_gate is
begin
    y <= not a;
end architecture structural;





