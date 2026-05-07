library ieee;
use ieee.std_logic_1164.all;

entity SLT_for_Nbits_data is
    generic( N : integer := 4 );
    port (
        a, b : in  std_logic_vector(N-1 downto 0);
        less : out std_logic
    );
end entity;

architecture structural of SLT_for_Nbits_data is
    -- Components required
    component and_gate is
        port (a, b : in std_logic; y : out std_logic);
    end component;
    component or_gate is
        port (a, b : in std_logic; y : out std_logic);
    end component;
    component xor_gate is
        port (a, b : in std_logic; y : out std_logic);
    end component;
    component not_gate is
        port (a : in std_logic; y : out std_logic);
    end component;

    -- Signal to ripple the "less than" result from MSB to LSB
    -- lt_ripple(N) is the initial '0', lt_ripple(0) is the final answer
    signal lt_ripple : std_logic_vector(N downto 0);

begin
    -- The "incoming" less-than signal for the very first bit (MSB) is 0
    lt_ripple(N) <= '0';

    GEN_COMP: for i in N-1 downto 0 generate
        signal a_inv, eq_pre, is_eq, bit_less, carry_less : std_logic;
    begin
        -- Step 1: Check if this specific bit is less (not A and B)
        U1: not_gate port map(a => a(i), y => a_inv);
        U2: and_gate port map(a => a_inv, b => b(i), y => bit_less);

        -- Step 2: Check if this bit is equal (A xnor B)
        -- We get XNOR by doing (A xor B) then NOT the result
        U3: xor_gate port map(a => a(i), b => b(i), y => eq_pre);
        U4: not_gate port map(a => eq_pre, y => is_eq);

        -- Step 3: Combine with previous bits
        U5: and_gate port map(a => is_eq, b => lt_ripple(i+1), y => carry_less);
        U6: or_gate  port map(a => bit_less, b => carry_less, y => lt_ripple(i));
    end generate;

    -- The final output comes from the ripple result of the last bit (LSB)
    less <= lt_ripple(0);

end architecture structural;