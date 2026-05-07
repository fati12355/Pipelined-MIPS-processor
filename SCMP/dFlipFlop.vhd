library ieee;
use ieee.std_logic_1164.all;

entity dFlipFlop is 
    port (
        clk   : in  std_logic;
        reset : in  std_logic;  -- Active high reset
        d     : in  std_logic;
        q     : out std_logic
    );
end entity dFlipFlop;

architecture behavioral of dFlipFlop is
begin
    process(clk, reset)
    begin
        if reset = '1' then
            q <= '0';
        elsif rising_edge(clk) then
            q <= d;
        end if;
    end process;
end architecture behavioral;