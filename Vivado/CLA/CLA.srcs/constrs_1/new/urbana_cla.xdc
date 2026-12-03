# Inputs from Slide Switches SW0..SW8 & BTN0 (Bank 35 - LVCMOS25)
set_property -dict { PACKAGE_PIN G1 IOSTANDARD LVCMOS25 } [get_ports { a_in[0] }];   # SW0
set_property -dict { PACKAGE_PIN F2 IOSTANDARD LVCMOS25 } [get_ports { a_in[1] }];   # SW1
set_property -dict { PACKAGE_PIN F1 IOSTANDARD LVCMOS25 } [get_ports { a_in[2] }];   # SW2
set_property -dict { PACKAGE_PIN E2 IOSTANDARD LVCMOS25 } [get_ports { a_in[3] }];   # SW3

set_property -dict { PACKAGE_PIN E1 IOSTANDARD LVCMOS25 } [get_ports { b_in[0] }];   # SW4
set_property -dict { PACKAGE_PIN D2 IOSTANDARD LVCMOS25 } [get_ports { b_in[1] }];   # SW5
set_property -dict { PACKAGE_PIN D1 IOSTANDARD LVCMOS25 } [get_ports { b_in[2] }];   # SW6
set_property -dict { PACKAGE_PIN C2 IOSTANDARD LVCMOS25 } [get_ports { b_in[3] }];   # SW7

set_property -dict { PACKAGE_PIN B2 IOSTANDARD LVCMOS25 } [get_ports { cin }];       # SW8
set_property -dict { PACKAGE_PIN J2 IOSTANDARD LVCMOS25 } [get_ports { reset }];     # BTN0

# External Clock from DSO on PmodA Pin 1 (Bank 15 - LVCMOS33)
set_property -dict { PACKAGE_PIN F14 IOSTANDARD LVCMOS33 } [get_ports { clk }];      # JA1_P (Pin 1)
create_clock -add -name ext_dso_clk -period 10000.00 -waveform {0 5000} [get_ports { clk }];

# Outputs to Oscilloscope on PmodA (Bank 15 - LVCMOS33)
set_property -dict { PACKAGE_PIN F15 IOSTANDARD LVCMOS33 } [get_ports { cout_out }]; # JA1_N (Pin 2)
set_property -dict { PACKAGE_PIN J13 IOSTANDARD LVCMOS33 } [get_ports { s_out[0] }]; # JA3_P (Pin 7)
set_property -dict { PACKAGE_PIN J14 IOSTANDARD LVCMOS33 } [get_ports { s_out[1] }]; # JA3_N
set_property -dict { PACKAGE_PIN E14 IOSTANDARD LVCMOS33 } [get_ports { s_out[2] }]; # JA4_P
set_property -dict { PACKAGE_PIN E15 IOSTANDARD LVCMOS33 } [get_ports { s_out[3] }]; # JA4_N