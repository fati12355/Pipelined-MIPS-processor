library ieee;
use ieee.std_logic_1164.all;

entity full_adder1bit is
	port(
	a : in std_logic;
	b : in std_logic;
	c : in std_logic;
	sum : out std_logic;
	carry_out : out std_logic
);
end entity full_adder1bit;


architecture structural of full_adder1bit is
	component and_gate is
		 port (
			  a, b : in  std_logic;
			  y    : out std_logic
		 );
	end component;

	component  or_gate is
		 port (
			  a, b : in  std_logic;
			  y    : out std_logic
		 );
	end component;
	
	component xor_gate is
		port(
			a : in std_logic;
			b : in std_logic;
			y : out std_logic
		);
	end component;
	
signal a_and_b, a_xor_b, c_and_axorb: std_logic;

begin
---USING TWO HALF ADDERS	
	XORAB: xor_gate port map (a => a, b => b, y => a_xor_b);
	CXORAB: xor_gate port map (a => a_xor_b, b => c, y => sum);
	CANDAXORB: and_gate port map(a => a_xor_b, b => c, y => c_and_axorb);
	AB: and_gate port map(a => a, b => b, y => a_and_b);

	OROFAND: or_gate port map (a => a_and_b, b => c_and_axorb, y => carry_out);
	
	end architecture structural;
	
	