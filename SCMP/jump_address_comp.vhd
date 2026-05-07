library ieee;
use ieee.std_logic_1164.all;

entity jump_address_comp is
    port (
        instr_25_0 : in  std_logic_vector(25 downto 0); -- The 26-bit immediate
        pc_31_28   : in  std_logic_vector(3 downto 0);  -- The 4 MSB of the PC
        jump_addr  : out std_logic_vector(31 downto 0)  -- The final 32-bit target
    );
end jump_address_comp;

architecture Behavioral of jump_address_comp is
begin
    -- In hardware, a "Shift Left 2" is just wiring.
    -- We append "00" to the end and concatenate the PC bits to the front.
    
    jump_addr <= pc_31_28 & instr_25_0 & "00";

end Behavioral;