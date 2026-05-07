--------------------------------------------------------------------------------
-- Title         : 32-bit Register
-- Project       : VHDL Synthesis Overview
-------------------------------------------------------------------------------
-- File          : reg32.vhd
-- Description   : 32-bit register implemented using structural RTL VHDL
--                 and a generate statement.
--------------------------------------------------------------------------------

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY reg32 IS
	PORT(
		i_resetBar, i_load : IN  STD_LOGIC;
		i_clock            : IN  STD_LOGIC;
		i_Value            : IN  STD_LOGIC_VECTOR(31 downto 0);
		o_Value            : OUT STD_LOGIC_VECTOR(31 downto 0)
	);
END reg32;

ARCHITECTURE rtl OF reg32 IS

	SIGNAL int_Value, int_notValue : STD_LOGIC_VECTOR(31 downto 0);

	-- Composant D flip-flop avec enable et reset
	COMPONENT enARdFF_2
		PORT(
			i_resetBar : IN  STD_LOGIC;
			i_d        : IN  STD_LOGIC;
			i_enable   : IN  STD_LOGIC;
			i_clock    : IN  STD_LOGIC;
			o_q, o_qBar: OUT STD_LOGIC
		);
	END COMPONENT;

BEGIN

	-- Génération des 32 flip-flops
	gen_reg : FOR i IN 31 DOWNTO 0 GENERATE
		reg_i : enARdFF_2
		PORT MAP (
			i_resetBar => i_resetBar,
			i_d        => i_Value(i),
			i_enable   => i_load,
			i_clock    => i_clock,
			o_q        => int_Value(i),
			o_qBar     => int_notValue(i)
		);
	END GENERATE gen_reg;

	-- Sortie du registre
	o_Value <= int_Value;

END rtl;