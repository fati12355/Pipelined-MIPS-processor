library ieee;
use ieee.std_logic_1164.all;

entity Nbits_8to1_mux is
    generic ( N : integer := 4 );
    port (
        d0, d1, d2, d3, d4, d5, d6, d7 : in std_logic_vector(N-1 downto 0);
        sel : in  std_logic_vector(2 downto 0);
        y   : out std_logic_vector(N-1 downto 0)
    );
end entity;

architecture behavioral of Nbits_8to1_mux is
begin
    process(sel, d0, d1, d2, d3, d4, d5, d6, d7)
    begin
        case sel is
            when "000" => y <= d0;
            when "001" => y <= d1;
            when "010" => y <= d2;
            when "011" => y <= d3;
            when "100" => y <= d4;
            when "101" => y <= d5;
            when "110" => y <= d6;
            when "111" => y <= d7;
            when others => y <= (others => '0');
        end case;
    end process;
end architecture;