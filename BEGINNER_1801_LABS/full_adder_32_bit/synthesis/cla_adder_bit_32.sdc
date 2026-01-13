create_clock -period 5 -name VIR_CLK -waveform {0 2.5}
set_input_delay 1 {get_ports all}
set_output_delay 1 {get_ports all}
