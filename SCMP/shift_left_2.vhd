library ieee;
use ieee.std_logic_1164.all;

entity shift_left_2 is
    port (
        data_in  : in  std_logic_vector(31 downto 0);
        data_out : out std_logic_vector(31 downto 0)
    );
end shift_left_2;

architecture Behavioral of shift_left_2 is
begin
    -- We take bits 29 down to 0 and move them to positions 31 down to 2.
    -- Then we concatenate "00" at the end.
    -- Total width remains 32 bits.
    
    data_out <= data_in(29 downto 0) & "00";

end Behavioral;