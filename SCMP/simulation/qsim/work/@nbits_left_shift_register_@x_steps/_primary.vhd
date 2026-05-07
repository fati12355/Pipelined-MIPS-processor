library verilog;
use verilog.vl_types.all;
entity Nbits_left_shift_register_X_steps is
    port(
        clk             : in     vl_logic;
        reset           : in     vl_logic;
        load            : in     vl_logic;
        shift           : in     vl_logic;
        data_in         : in     vl_logic_vector(7 downto 0);
        data_out        : out    vl_logic_vector(7 downto 0);
        zero            : out    vl_logic
    );
end Nbits_left_shift_register_X_steps;
