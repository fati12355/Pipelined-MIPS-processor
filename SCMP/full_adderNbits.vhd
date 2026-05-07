library ieee;
use ieee.std_logic_1164.all;

entity full_adderNbits is
    generic(
        N : integer := 4  -- Default to 4 bits, can be overridden when instantiated
    );
    port(
			
        a         : in std_logic_vector(N-1 downto 0);
        b         : in std_logic_vector(N-1 downto 0);
        c_in      : in std_logic;
        sum       : out std_logic_vector(N-1 downto 0);
        carry_out : out std_logic
		  
    );
end entity full_adderNbits;

architecture structural of full_adderNbits is
    component full_adder1bit is
        port(
            a         : in std_logic;
            b         : in std_logic;
            c         : in std_logic;
            sum       : out std_logic;
            carry_out : out std_logic
        );
    end component;

    signal carry_chain : std_logic_vector(N downto 0);
    
begin
    -- Connect the input carry to the first stage
    carry_chain(0) <= c_in;
    
    -- Generate N full adder instances
    GEN_ADDERS: for i in 0 to N-1 generate
        FA: full_adder1bit
            port map(
                a         => a(i),
                b         => b(i),
                c         => carry_chain(i),
                sum       => sum(i),
                carry_out => carry_chain(i+1)
            );
    end generate GEN_ADDERS;
    
    -- Connect the final carry out
    carry_out <= carry_chain(N);
	 
	  

    
end architecture structural;