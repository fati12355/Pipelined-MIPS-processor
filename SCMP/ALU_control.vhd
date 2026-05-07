library ieee;
use ieee.std_logic_1164.all;

entity ALU_control is
	port(
	ALUop : in std_logic_vector(1 downto 0);
	funct : in std_logic_vector(5 downto 0);
	operation : out std_logic_vector(2 downto 0)
	);
end entity ALU_control;

architecture structurale of ALU_control is
	component and_gate is
		 port (
			  a, b : in  std_logic;
			  y    : out std_logic
		 );
	end component;
	
	component or_gate is
    port (
        a, b : in  std_logic;
        y    : out std_logic
    );
	end component;
	
	signal f3orf0, and1, and2,op2, op1,op0 : std_logic;
	
begin
	LEVEL1: or_gate port map(
		a => funct(3),
		b => funct(0),
		y => f3orf0
	);
	
	LEVEL2: and_gate port map(
		a => ALUop(1),
		b => funct(1),
		y => and1
	);
	
	LEVEL2_2: and_gate port map(
		a => ALUop(1),
		b => f3orf0,
		y => op0
	);
	
	LEVEL3: or_gate port map(
		a => ALUop(0),
		b => and1,
		y => op2
	);
	
	LEVEL3_2: or_gate port map(
		a => not(ALUop(1)),
		b => not(funct(2)),
		y => op1
	);
	
	
	operation <= op2 & op1 & op0;
	
end architecture structurale;