library ieee;
use ieee.std_logic_1164.all;

entity mux_8to1 is
    port (
        d   : in  std_logic_vector(7 downto 0);
        sel : in  std_logic_vector(2 downto 0);
        y   : out std_logic
    );
end entity;

architecture structural of mux_8to1 is
    component mux_4to1 is
        port (a, b, c, d : in std_logic; sel : in std_logic_vector(1 downto 0); y : out std_logic);
    end component;

    -- We need a 2-to-1 MUX for the final selection stage
    component mux_2to1 is
        port (d0, d1, s : in std_logic; y : out std_logic);
    end component;

    signal mux4_low_out, mux4_high_out : std_logic;
begin
    -- First 4 inputs (0 to 3)
    MUX_LOW: mux_4to1 port map(
        a => d(0), b => d(1), c => d(2), d => d(3), 
        sel => sel(1 downto 0), 
        y => mux4_low_out
    );

    -- Next 4 inputs (4 to 7)
    MUX_HIGH: mux_4to1 port map(
        a => d(4), b => d(5), c => d(6), d => d(7), 
        sel => sel(1 downto 0), 
        y => mux4_high_out
    );

    -- Final selection using the MSB of the select signal (sel(2))
    FINAL_STAGE: mux_2to1 port map(
        d0 => mux4_low_out, 
        d1 => mux4_high_out, 
        s  => sel(2), 
        y  => y
    );
end architecture;