library ieee;
use ieee.std_logic_1164.all;

entity sign_extender is
    generic (
        N : positive := 8;  -- Input width
        X : positive := 16  -- Output width (X > N)
    );
    port (
        data_in  : in  std_logic_vector(N-1 downto 0);
        data_out : out std_logic_vector(X-1 downto 0)
    );
end entity sign_extender;

architecture structural of sign_extender is
    -- We treat the MSB of the input as the sign bit
    signal sign_bit : std_logic;
begin

    sign_bit <= data_in(N-1);

    ------------------------------------------------------------------
    -- Mapping the lower N bits directly
    ------------------------------------------------------------------
    GEN_LOWER: for i in 0 to N-1 generate
        data_out(i) <= data_in(i);
    end generate GEN_LOWER;

    ------------------------------------------------------------------
    -- Replicating the sign bit for the upper (X - N) bits
    ------------------------------------------------------------------
    GEN_UPPER: for i in N to X-1 generate
        data_out(i) <= sign_bit;
    end generate GEN_UPPER;

end architecture structural;