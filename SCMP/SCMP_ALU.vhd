library ieee;
use ieee.std_logic_1164.all;

entity SCMP_ALU is
    generic( 
        N : integer := 32 
    );
    port(
        op_sel: in std_logic_vector(2 downto 0);
        data1 : in  std_logic_vector (31 downto 0);
        data2 : in std_logic_vector (31 downto 0);
        dataOut : out std_logic_vector (31 downto 0);
        zero : out std_logic 
    );
end entity SCMP_ALU;

architecture structural of SCMP_ALU is
    component add_sub_Nbits is
         generic(
              N : integer := 4  
         );
         port(
              a        : in std_logic_vector(N-1 downto 0);
              b        : in std_logic_vector(N-1 downto 0);
              add_sub  : in std_logic;  
              sum      : out std_logic_vector(N-1 downto 0);
              carry    : out std_logic;
              overflow : out std_logic
         );
    end component;
    
    component Nbits_or_gate is
         generic(
              N : integer := 4  
         );
         port (
              a, b : in  std_logic_vector(N-1 downto 0);
              y    : out std_logic_vector(N-1 downto 0)
         );
    end component;
    
    component Nbits_and_gate is
         generic(
              N : integer := 4  
         );
         port (
              a, b : in  std_logic_vector(N-1 downto 0);
              y    : out std_logic_vector(N-1 downto 0)
         );
    end component;
    
    component SLT_for_Nbits_data is
         generic( 
                N : integer := 4  
         );
         port (
              a, b : in  std_logic_vector(N-1 downto 0);
              less : out std_logic
         );
    end component;
    
    component mux_4to1_Nbits is
    generic(
        N : integer := 8  
    );
    port(
        a   : in std_logic_vector(N-1 downto 0);  
        b   : in std_logic_vector(N-1 downto 0);  
        c   : in std_logic_vector(N-1 downto 0);  
        d   : in std_logic_vector(N-1 downto 0);  
        sel : in std_logic_vector (1 downto 0);                        
        y   : out std_logic_vector(N-1 downto 0)  
    );
    end component;
    
    signal a_s, slt_ovfl : std_logic;
    signal mux_sel : std_logic_vector(1 downto 0);
    signal slt_bit : std_logic;
    signal out1, out2, out3, out4, slt_output, mux_out, temp : std_logic_vector(31 downto 0);
    
begin
    a_s <= not(op_sel(2));
    
    with op_sel select
    mux_sel <= "00" when "000",
               "01" when "001",
               "10" when "111",
               "11" when "010" | "110",
               "00" when others;
    
    AND_INST: Nbits_and_gate
         generic map(
              N => 32
         )
         port map(
              a => data1,
              b => data2,
              y => out1
         );
         
    OR_INST: Nbits_or_gate 
         generic map(
              N => 32
         )
         port map(
              a => data1,
              b => data2,
              y => out2
         );
         
    ADD_INST: add_sub_Nbits
         generic map(
              N => 32
         )
         port map(
              a => data1,
              b => data2, 
              add_sub => a_s, 
              sum => out3,
              carry => open,
              overflow => open
         );
         
    SLT_INST: add_sub_Nbits
    generic map( N => 32 )
    port map(
        a => data1,         
        b => data2,         
        add_sub => '0',     -- Hardcoded to 0 because SLT always subtracts
        sum => temp,
        overflow => slt_ovfl -- Connected for safety
    );

--  SLT bit logic
		slt_bit <= temp(31) xor slt_ovfl;    
    slt_output <= (31 downto 1 => '0') & slt_bit;
    
    MUX_INST: mux_4to1_Nbits 
        generic map(
            N => 32
        )
        port map(
            a => out1,
            b => out2,
            c => slt_output,
            d => out3,
            sel => mux_sel,
            y   => mux_out
        );
     
    dataOut <= mux_out;
	zero <= '1' when mux_out = (mux_out'range => '0') else '0';    
end architecture structural;