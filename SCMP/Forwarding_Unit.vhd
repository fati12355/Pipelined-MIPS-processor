library ieee;
use ieee.std_logic_1164.all;

entity Forwarding_Unit is
    port (
        -- Inputs from ID/EX (Current instruction)
        ID_EX_RegisterRs : in std_logic_vector(4 downto 0);
        ID_EX_RegisterRt : in std_logic_vector(4 downto 0);
        
        -- Inputs from EX/MEM (Instruction 1 step ahead)
        EX_MEM_RegisterRd : in std_logic_vector(4 downto 0);
        EX_MEM_RegWrite   : in std_logic;
        
        -- Inputs from MEM/WB (Instruction 2 steps ahead)
        MEM_WB_RegisterRd : in std_logic_vector(4 downto 0);
        MEM_WB_RegWrite   : in std_logic;
        
        -- Outputs to ALU Muxes
        ForwardA : out std_logic_vector(1 downto 0); -- Controls Mux for data1
        ForwardB : out std_logic_vector(1 downto 0)  -- Controls Mux for data2
    );
end entity;

architecture behavioral of Forwarding_Unit is
begin
    process(ID_EX_RegisterRs, ID_EX_RegisterRt, 
        EX_MEM_RegisterRd, EX_MEM_RegWrite, 
        MEM_WB_RegisterRd, MEM_WB_RegWrite)
    begin
        -- Default: Use original values from Register File (00)
        ForwardA <= "00";
        ForwardB <= "00";

        -- FORWARD A (RS Source)
        -- EX Hazard (Highest priority - most recent data)
        if (EX_MEM_RegWrite = '1' and EX_MEM_RegisterRd /= "00000" 
            and EX_MEM_RegisterRd = ID_EX_RegisterRs) then
            ForwardA <= "10";
            
        -- MEM Hazard
        elsif (MEM_WB_RegWrite = '1' and MEM_WB_RegisterRd /= "00000" 
               and MEM_WB_RegisterRd = ID_EX_RegisterRs) then
            ForwardA <= "01";
        end if;

        -- FORWARD B (RT Source)
        -- EX Hazard
        if (EX_MEM_RegWrite = '1' and EX_MEM_RegisterRd /= "00000" 
            and EX_MEM_RegisterRd = ID_EX_RegisterRt) then
            ForwardB <= "10";
            
        -- MEM Hazard
        elsif (MEM_WB_RegWrite = '1' and MEM_WB_RegisterRd /= "00000" 
               and MEM_WB_RegisterRd = ID_EX_RegisterRt) then
            ForwardB <= "01";
        end if;
    end process;
end architecture;