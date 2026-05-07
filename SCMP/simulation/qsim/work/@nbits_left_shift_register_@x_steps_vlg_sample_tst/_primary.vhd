library verilog;
use verilog.vl_types.all;
entity Nbits_left_shift_register_X_steps_vlg_sample_tst is
    port(
        clk             : in     vl_logic;
        data_in         : in     vl_logic_vector(7 downto 0);
        load            : in     vl_logic;
        reset           : in     vl_logic;
        shift           : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end Nbits_left_shift_register_X_steps_vlg_sample_tst;
