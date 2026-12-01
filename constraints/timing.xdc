create_clock -name cpu_clk -period 50.000 [get_ports clk]
set_input_delay -clock cpu_clk 2.000 [get_ports reset]
set_output_delay -clock cpu_clk 2.000 [get_ports {halted trap pc[*] instruction[*] debug_a0[*]}]
