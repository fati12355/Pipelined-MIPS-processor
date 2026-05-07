library ieee;
use ieee.std_logic_1164.all;

-- N-bit 4-to-1 multiplexer
entity mux_4to1_Nbits is
    generic(
        N : integer := 8  -- Default to 8 bits, can be overridden
    );
    port(
        a   : in std_logic_vector(N-1 downto 0);  -- N-bit input a
        b   : in std_logic_vector(N-1 downto 0);  -- N-bit input b
		  c   : in std_logic_vector(N-1 downto 0);  -- N-bit input c
        d   : in std_logic_vector(N-1 downto 0);  -- N-bit input d

        sel : in std_logic_vector (1 downto 0);                        -- 1-bit select signal
        y   : out std_logic_vector(N-1 downto 0)  -- N-bit output
    );
end entity mux_4to1_Nbits;

architecture structural of mux_4to1_Nbits is
    -- Component declaration for 1-bit multiplexer
    component mux_4to1 is
		 port (
			  a, b, c, d : in  std_logic;
			  sel        : in  std_logic_vector(1 downto 0);
			  y          : out std_logic
		 );
    end component;

begin
    -- Generate N individual 2-to-1 multiplexers
    GEN_MUX: for i in 0 to N-1 generate
        mux_bit: mux_4to1
        port map(
            a   => a(i),        -- Connect a(i) to input a
            b   => b(i),        -- Connect b(i) to input b
				c   => c(i),        -- Connect b(i) to input b
				d   => d(i),        -- Connect b(i) to input b
            sel => sel,          -- Connect select signal to the mux
            y   => y(i)         -- Connect output to y(i)
        );
    end generate GEN_MUX;
end architecture structural;
