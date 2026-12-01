
#========================================
# SDC for 8-bit Barrel Shifter
#========================================

# Virtual clock
create_clock -name virtual_clk -period 10

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks virtual_clk]

# Input delay constraints
set_input_delay 2 -clock virtual_clk \
[get_ports {data_in[0] data_in[1] data_in[2] data_in[3] data_in[4] data_in[5] data_in[6] data_in[7]}]

set_input_delay 2 -clock virtual_clk \
[get_ports {shift_amt[0] shift_amt[1] shift_amt[2]}]

set_input_delay 2 -clock virtual_clk \
[get_ports {shift_op[0] shift_op[1] shift_op[2]}]

# Input transition
set_input_transition 0.1 \
[get_ports {data_in[0] data_in[1] data_in[2] data_in[3] data_in[4] data_in[5] data_in[6] data_in[7]}]

set_input_transition 0.1 \
[get_ports {shift_amt[0] shift_amt[1] shift_amt[2]}]

set_input_transition 0.1 \
[get_ports {shift_op[0] shift_op[1] shift_op[2]}]

# Output delay constraints
set_output_delay 2 -clock virtual_clk \
[get_ports {data_out[0] data_out[1] data_out[2] data_out[3] data_out[4] data_out[5] data_out[6] data_out[7]}]

# Output load
set_load 0.05 \
[get_ports {data_out[0] data_out[1] data_out[2] data_out[3] data_out[4] data_out[5] data_out[6] data_out[7]}]

#========================================
# End of SDC
#========================================
