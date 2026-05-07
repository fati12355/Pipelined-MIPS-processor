library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- ====================================================
-- 32x32 Register File
-- 2 read ports, 1 write port
-- Utilise un registre 32 bits : reg32
-- ====================================================
entity register_file_32x32 is
    Port (
        i_clock      : in  STD_LOGIC;
        i_resetBar   : in  STD_LOGIC;
        i_RegWrite   : in  STD_LOGIC;
        i_WriteAddr  : in  STD_LOGIC_VECTOR(4 downto 0);
        i_ReadAddr1  : in  STD_LOGIC_VECTOR(4 downto 0);
        i_ReadAddr2  : in  STD_LOGIC_VECTOR(4 downto 0);
        i_WriteData  : in  STD_LOGIC_VECTOR(31 downto 0);
        o_ReadData1  : out STD_LOGIC_VECTOR(31 downto 0);
        o_ReadData2  : out STD_LOGIC_VECTOR(31 downto 0)
    );
end register_file_32x32;

architecture structural of register_file_32x32 is

    -------------------------------------------------
    -- COMPO	E	TS
    -------------------------------------------------
    component decoder5to32
        Port (
            S : in  STD_LOGIC_VECTOR(4 downto 0);
            Y : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component mux32to1_32bit
        Port (
            D0,D1,D2,D3,D4,D5,D6,D7,
            D8,D9,D10,D11,D12,D13,D14,D15,
            D16,D17,D18,D19,D20,D21,D22,D23,
            D24,D25,D26,D27,D28,D29,D30,D31 : in STD_LOGIC_VECTOR(31 downto 0);
            S : in STD_LOGIC_VECTOR(4 downto 0);
            Y : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component parallel_load_register is
    generic (
				N : positive := 8
    );
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        load     : in  std_logic;  -- 1 = load data_in, 0 = hold
        data_in  : in  std_logic_vector(N-1 downto 0);
        data_out : out std_logic_vector(N-1 downto 0)
    );
    end component;

    -------------------------------------------------
    -- SIG	ALS I	TER	ES
    -------------------------------------------------
    signal dec_out    : STD_LOGIC_VECTOR(31 downto 0);
    signal we_signals : STD_LOGIC_VECTOR(31 downto 0);
    type reg_array_32x32 is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
    signal reg_data   : reg_array_32x32;

begin

    -------------------------------------------------
    -- DECODER (Write Address)
    -------------------------------------------------
    DEC: decoder5to32
        port map(
            S => i_WriteAddr,
            Y => dec_out
        );

    -------------------------------------------------
    -- SIG	ALS DE WRITE E	ABLE
    -------------------------------------------------
    gen_we: for i in 0 to 31 generate
        we_signals(i) <= dec_out(i) and i_RegWrite;
    end generate;

    -------------------------------------------------
    -- I	STA	CIATIO	 DES 32 REGISTRES 32 BITS
    -------------------------------------------------
    gen_regs: for i in 0 to 31 generate
        REG: parallel_load_register
		  generic map (
				N => 32
			)
            port map(
                reset => i_resetBar,
                load     => we_signals(i),
                clk    => i_clock,
                data_in    => i_WriteData,
                data_out    => reg_data(i)
            );
    end generate;

    -------------------------------------------------
    -- READ PORT 1
    -------------------------------------------------
    MUX1: mux32to1_32bit
        port map(
            reg_data(0), reg_data(1), reg_data(2), reg_data(3),
            reg_data(4), reg_data(5), reg_data(6), reg_data(7),
            reg_data(8), reg_data(9), reg_data(10), reg_data(11),
            reg_data(12), reg_data(13), reg_data(14), reg_data(15),
            reg_data(16), reg_data(17), reg_data(18), reg_data(19),
            reg_data(20), reg_data(21), reg_data(22), reg_data(23),
            reg_data(24), reg_data(25), reg_data(26), reg_data(27),
            reg_data(28), reg_data(29), reg_data(30), reg_data(31),
            i_ReadAddr1,
            o_ReadData1
        );

    -------------------------------------------------
    -- READ PORT 2
    -------------------------------------------------
    MUX2: mux32to1_32bit
        port map(
            reg_data(0), reg_data(1), reg_data(2), reg_data(3),
            reg_data(4), reg_data(5), reg_data(6), reg_data(7),
            reg_data(8), reg_data(9), reg_data(10), reg_data(11),
            reg_data(12), reg_data(13), reg_data(14), reg_data(15),
            reg_data(16), reg_data(17), reg_data(18), reg_data(19),
            reg_data(20), reg_data(21), reg_data(22), reg_data(23),
            reg_data(24), reg_data(25), reg_data(26), reg_data(27),
            reg_data(28), reg_data(29), reg_data(30), reg_data(31),
            i_ReadAddr2,
            o_ReadData2
        );

end structural;