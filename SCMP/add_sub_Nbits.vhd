library ieee;
use ieee.std_logic_1164.all;

entity add_sub_Nbits is
    generic(
        N : integer := 4  -- Default to 4 bits
    );
    port(
        a       : in std_logic_vector(N-1 downto 0);
        b       : in std_logic_vector(N-1 downto 0);
        add_sub : in std_logic;  -- 1 for addition, 0 for subtraction
        sum     : out std_logic_vector(N-1 downto 0);
        carry   : out std_logic;
        overflow : out std_logic
    );
end entity add_sub_Nbits;

architecture structural of add_sub_Nbits is
    -- Component declarations
    component full_adderNbits is
        generic(
            N : integer := 4
        );
        port(
            a         : in std_logic_vector(N-1 downto 0);
            b         : in std_logic_vector(N-1 downto 0);
            c_in      : in std_logic;
            sum       : out std_logic_vector(N-1 downto 0);
            carry_out : out std_logic
        );
    end component;
    
    component mux_2to1_Nbits is
        generic(
            N : integer := 8
        );
        port(
            a   : in std_logic_vector(N-1 downto 0);
            b   : in std_logic_vector(N-1 downto 0);
            sel : in std_logic;
            y   : out std_logic_vector(N-1 downto 0)
        );
    end component;
    
    component mux_2to1 is
        port(
            a   : in std_logic;
            b   : in std_logic;
            sel : in std_logic;
            y   : out std_logic
        );
    end component;
    
    -- Signal declarations
    signal b_inverted : std_logic_vector(N-1 downto 0);
    signal b_modified : std_logic_vector(N-1 downto 0);
    signal c_in_val   : std_logic;
    signal sum_int    : std_logic_vector(N-1 downto 0);  -- Internal sum signal
    
begin
    -- Invert b for subtraction (one's complement)
    GEN_INVERT: for i in 0 to N-1 generate
        b_inverted(i) <= not b(i);
    end generate GEN_INVERT;
    
    -- MUX: select between b_inverted (subtraction) or b (addition)
    -- IMPORTANT: When sel=0, mux selects 'a'; when sel=1, mux selects 'b'
    -- So: a = b_inverted (for subtraction when add_sub=0)
    --     b = b (for addition when add_sub=1)
    MUX_INST: mux_2to1_Nbits
        generic map(N => N)
        port map(
            a   => b_inverted,  -- Selected when sel=0 (subtraction)
            b   => b,           -- Selected when sel=1 (addition)
            sel => add_sub,     -- 0 for subtraction, 1 for addition
            y   => b_modified
        );
    
    -- MUX for c_in: 
    -- For addition (add_sub=1): c_in = 0
    -- For subtraction (add_sub=0): c_in = 1
    -- a = '1' (selected when sel=0 = subtraction)
    -- b = '0' (selected when sel=1 = addition)
    CIN_MUX: mux_2to1
        port map(
            a   => '1',        -- Subtraction: c_in = 1
            b   => '0',        -- Addition: c_in = 0
            sel => add_sub,    -- Select: 0 for sub, 1 for add
            y   => c_in_val
        );
    
    -- Instantiate the N-bit adder
    -- Operation: a + b_modified + c_in_val
    -- When add_sub=1 (addition): a + b + 0
    -- When add_sub=0 (subtraction): a + (not b) + 1 = a - b (two's complement)
    ADDER_INST: full_adderNbits
        generic map(N => N)
        port map(
            a         => a,
            b         => b_modified,
            c_in      => c_in_val,
            sum       => sum_int,
            carry_out => carry
        );
    
    -- Connect internal signal to output
    sum <= sum_int;
    
    -- Overflow detection for signed arithmetic
    process(a, b, add_sub, sum_int)
    begin
        if add_sub = '1' then  -- Addition
            overflow <= (a(N-1) and b(N-1) and not sum_int(N-1)) or 
                       (not a(N-1) and not b(N-1) and sum_int(N-1));
        else  -- Subtraction (a - b)
            overflow <= (a(N-1) and not b(N-1) and not sum_int(N-1)) or 
                       (not a(N-1) and b(N-1) and sum_int(N-1));
        end if;
    end process;
    
end architecture structural;