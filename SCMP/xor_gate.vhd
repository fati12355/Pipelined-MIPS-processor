library ieee;
use ieee.std_logic_1164.all;

entity xor_gate is
	port(
	a : in std_logic;
	b : in std_logic;
	y : out std_logic
);
end entity xor_gate;


architecture structural of xor_gate is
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

	component not_gate is
		port (
				  a : in  std_logic;
				  y : out std_logic
			 );
	end component;

	signal nota, notb, a_and_notb, nota_and_b : std_logic;
	
	begin 
		not_A: not_gate port map (a => a, y => nota);
		not_B: not_gate port map (a => b, y => notb);

		AandNotB: and_gate port map (a=> a, b => notb, y => a_and_notb);
		bandNotA : and_gate port map (a=> nota, b => b, y => nota_and_b);
		
		XORop: or_gate port map (a => a_and_notb, b => nota_and_b, y => y);
	end architecture structural;
		


