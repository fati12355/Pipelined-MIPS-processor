library verilog;
use verilog.vl_types.all;
entity Nbits_left_shift_register_X_steps_vlg_check_tst is
    port(
        data_out        : in     vl_logic_vector(7 downto 0);
        zero            : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end Nbits_left_shift_register_X_steps_vlg_check_tst;
