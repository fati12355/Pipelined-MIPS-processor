library ieee;
use ieee.std_logic_1164.all;

entity Hazard_Detection_Unit is
    port (
        -- Data Hazard Inputs
        ID_EX_MemRead    : in std_logic;
        ID_EX_RegisterRt : in std_logic_vector(4 downto 0);
        IF_ID_RegisterRs : in std_logic_vector(4 downto 0);
        IF_ID_RegisterRt : in std_logic_vector(4 downto 0);
        
        -- Control Hazard Inputs
        Branch_Taken     : in std_logic; -- (Branch AND Zero_Flag)
        
        -- Outputs
        PC_Write         : out std_logic;
        IF_ID_Write      : out std_logic;
        IF_ID_Flush      : out std_logic;
        Control_Sel      : out std_logic -- '1' to inject NOP
    );
end entity;

architecture behavioral of Hazard_Detection_Unit is
begin
    process(ID_EX_MemRead, ID_EX_RegisterRt, IF_ID_RegisterRs, IF_ID_RegisterRt, Branch_Taken)
    begin
        -- Default: Flowing normally
        PC_Write    <= '1';
        IF_ID_Write <= '1';
        IF_ID_Flush <= '0';
        Control_Sel <= '0';

        -- 1. DATA HAZARD (Load-Use Stall)
        if (ID_EX_MemRead = '1' and 
           (ID_EX_RegisterRt = IF_ID_RegisterRs or ID_EX_RegisterRt = IF_ID_RegisterRt)) then
            PC_Write    <= '0';
            IF_ID_Write <= '0';
            Control_Sel <= '1'; -- Inject Bubble
        end if;

        -- 2. CONTROL HAZARD (Branch Flush)
        -- If branch is taken, we must throw away the instruction we just fetched
        if (Branch_Taken = '1') then
            IF_ID_Flush <= '1';
            -- If you decide the branch in the EX stage, you might also need to flush ID_EX
        end if;
        
    end process;
end architecture;

--- Critical Implementation Tips for your BDF:
---The Flush Mechanism: For IF_ID_Flush, ensure your Pipeline Register component has a CLRN (Clear) or SCLR (Synchronous Clear) input. If you use a synchronous clear, the incorrect instruction will be wiped out on the next rising clock edge.

---The Bubble Mux: In your BDF, place a 2-to-1 MUX on the Control Bus output of your main Control Unit. When Control_Sel is high, the Mux should output all zeros (which is interpreted as a SLL $0, $0, 0 or a NOP).

---Branch Decision Point: If you are deciding your branch in the ID stage (to reduce the branch penalty to 1 cycle), you only need to flush the IF stage. If you decide it in the EX stage, you have to flush both IF and ID.