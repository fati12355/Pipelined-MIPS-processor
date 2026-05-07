library ieee;
use ieee.std_logic_1164.all;

entity SCMP_control_unit is
    port (
			jump : out std_logic;
        opCode : in std_logic_vector(5 downto 0);
		  RegDst : out std_logic;
		  ALUsrc: out std_logic;
		  MemToReg : out std_logic;
		  RegWrite : out std_logic;
		  MemRead : out std_logic;
		  MemWrite : out std_logic;
		  BranchIfEq : out std_logic;
		  BranchIfNotEq : out std_logic;
		  ALUop1 : out std_logic;
		  ALUop0 : out std_logic
    );
end entity SCMP_control_unit;

architecture structurale of SCMP_control_unit is

	component and_gate6 is
		 port (
			  a, b, c, d, e, f : in  std_logic;
			  y    : out std_logic
		 );
	end component;
	
	component or_gate is
		 port (
			  a, b : in  std_logic;
			  y    : out std_logic
		 );
	end component;
	
	signal rf, lw, sw, beq, bnq, ALUSrcSig, RegWriteSig, jump_sig : std_logic;
	
begin

	R_format:
		 and_gate6  
			 port map(
				a => not(opCode(5)),
				b => not(opCode(4)),
				c => not(opCode(3)),
				d => not(opCode(2)),
				e => not(opCode(1)),
				f => not(opCode(0)),
				y => rf
			);
			
	Load_W:
		 and_gate6  
			 port map(
				a => opCode(5),
				b => not(opCode(4)),
				c => not(opCode(3)),
				d => not(opCode(2)),
				e => opCode(1),
				f => opCode(0),
				y => lw
			);
			
	Store_W:
		 and_gate6  
			 port map(
				a => opCode(5),
				b => not(opCode(4)),
				c => opCode(3),
				d => not(opCode(2)),
				e => opCode(1),
				f => opCode(0),
				y => sw
			);
			
	B_EQ:
		 and_gate6  
			 port map(
				a => not(opCode(5)),
				b => not(opCode(4)),
				c => not(opCode(3)),
				d => opCode(2),
				e => not(opCode(1)),
				f => not(opCode(0)),
				y => beq
			);
			
	B_NQ:
		 and_gate6  
			 port map(
				a => not(opCode(5)),
				b => not(opCode(4)),
				c => not(opCode(3)),
				d => opCode(2),
				e => not(opCode(1)),
				f => opCode(0),
				y => bnq
			);
			
	Jump_inst:
		 and_gate6  
			 port map(
				a => not(opCode(5)),
				b => not(opCode(4)),
				c => not(opCode(3)),
				d => not(opCode(2)),
				e => opCode(1),
				f => not(opCode(0)),
				y => jump_sig
			);
			
	ALU_src:
		 or_gate  
			 port map(
				a => lw,
				b => sw,
				y => ALUSrcSig
			);
			
	Reg_Write:
		 or_gate  
			 port map(
				a => rf,
				b => lw,
				y => RegWriteSig
			);
			
	
			
	regDst <= rf;
	ALUsrc <= ALUSrcSig;
	MemToReg <= lw;
	RegWrite <= RegWriteSig;
	MemRead <= lw;
	MemWrite <= sw;
	branchIfEq <= beq;
	BranchIfNotEq <= bnq;
	ALUop1 <= rf;
	ALuop0 <= beq;
	jump <= jump_sig;
	
end architecture structurale;