library ieee;
use ieee.std_logic_1164.all;

-- N-bit and gate
entity Nbits_and_gate is
    generic(
        N : integer := 4  -- Default to 4 bits
    );
    port (
        a, b : in  std_logic_vector(N-1 downto 0);
        y    : out std_logic_vector(N-1 downto 0)
    );
end entity;

architecture structural of Nbits_and_gate is
    -- Component declaration: This must match your physical AND_gate entity
    component and_gate is
        port (
            a, b : in  std_logic;
            y    : out std_logic
        );
    end component;
    
    -- Internal signal to hold the results before outputting
    signal result: std_logic_vector(N-1 downto 0);
    
begin 

    GEN: for i in 0 to N-1 generate
        EACH_BIT: and_gate
            port map(
                a => a(i), 
                b => b(i), 
                y => result(i)
            );
    end generate GEN;

    y <= result;
end architecture structural;