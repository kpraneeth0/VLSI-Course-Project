# Inputs from Slide Switches SW0..SW15 & Pushbuttons (Bank 35 - LVCMOS25)
set_property -dict { PACKAGE_PIN G1 IOSTANDARD LVCMOS25 } [get_ports { a_in[0] }];   # SW0
set_property -dict { PACKAGE_PIN F2 IOSTANDARD LVCMOS25 } [get_ports { a_in[1] }];   # SW1
set_property -dict { PACKAGE_PIN F1 IOSTANDARD LVCMOS25 } [get_ports { a_in[2] }];   # SW2
set_property -dict { PACKAGE_PIN E2 IOSTANDARD LVCMOS25 } [get_ports { a_in[3] }];   # SW3
set_property -dict { PACKAGE_PIN E1 IOSTANDARD LVCMOS25 } [get_ports { a_in[4] }];   # SW4
set_property -dict { PACKAGE_PIN D2 IOSTANDARD LVCMOS25 } [get_ports { a_in[5] }];   # SW5
set_property -dict { PACKAGE_PIN D1 IOSTANDARD LVCMOS25 } [get_ports { a_in[6] }];   # SW6
set_property -dict { PACKAGE_PIN C2 IOSTANDARD LVCMOS25 } [get_ports { a_in[7] }];   # SW7

set_property -dict { PACKAGE_PIN B2 IOSTANDARD LVCMOS25 } [get_ports { b_in[0] }];   # SW8
set_property -dict { PACKAGE_PIN A4 IOSTANDARD LVCMOS25 } [get_ports { b_in[1] }];   # SW9
set_property -dict { PACKAGE_PIN A5 IOSTANDARD LVCMOS25 } [get_ports { b_in[2] }];   # SW10
set_property -dict { PACKAGE_PIN A6 IOSTANDARD LVCMOS25 } [get_ports { b_in[3] }];   # SW11
set_property -dict { PACKAGE_PIN C7 IOSTANDARD LVCMOS25 } [get_ports { b_in[4] }];   # SW12
set_property -dict { PACKAGE_PIN A7 IOSTANDARD LVCMOS25 } [get_ports { b_in[5] }];   # SW13
set_property -dict { PACKAGE_PIN B7 IOSTANDARD LVCMOS25 } [get_ports { b_in[6] }];   # SW14
set_property -dict { PACKAGE_PIN A8 IOSTANDARD LVCMOS25 } [get_ports { b_in[7] }];   # SW15

set_property -dict { PACKAGE_PIN J2 IOSTANDARD LVCMOS25 } [get_ports { reset }];     # BTN0
set_property -dict { PACKAGE_PIN J1 IOSTANDARD LVCMOS25 } [get_ports { cin }];       # BTN1
set_property -dict { PACKAGE_PIN G2 IOSTANDARD LVCMOS25 } [get_ports { simd_mode }]; # BTN2

# External Clock from DSO on PmodA Pin 1 (Bank 15 - LVCMOS33)
set_property -dict { PACKAGE_PIN F14 IOSTANDARD LVCMOS33 } [get_ports { clk }];      # JA1_P (Pin 1)
create_clock -add -name ext_dso_clk -period 10000.00 -waveform {0 5000} [get_ports { clk }];

# Outputs to Oscilloscope on PmodA (Bank 15 - LVCMOS33)
set_property -dict { PACKAGE_PIN F15 IOSTANDARD LVCMOS33 } [get_ports { cout_low }]; # JA1_N
set_property -dict { PACKAGE_PIN H13 IOSTANDARD LVCMOS33 } [get_ports { cout_out }]; # JA2_P
set_property -dict { PACKAGE_PIN H14 IOSTANDARD LVCMOS33 } [get_ports { s_out[0] }]; # JA2_N
set_property -dict { PACKAGE_PIN J13 IOSTANDARD LVCMOS33 } [get_ports { s_out[1] }]; # JA3_P (Pin 7)
set_property -dict { PACKAGE_PIN J14 IOSTANDARD LVCMOS33 } [get_ports { s_out[2] }]; # JA3_N
set_property -dict { PACKAGE_PIN E14 IOSTANDARD LVCMOS33 } [get_ports { s_out[3] }]; # JA4_P
set_property -dict { PACKAGE_PIN E15 IOSTANDARD LVCMOS33 } [get_ports { s_out[4] }]; # JA4_N

# Remaining Outputs to Oscilloscope on PmodB (Bank 15 - LVCMOS33)
set_property -dict { PACKAGE_PIN H18 IOSTANDARD LVCMOS33 } [get_ports { s_out[5] }]; # JB1_P (Pin 1)
set_property -dict { PACKAGE_PIN G18 IOSTANDARD LVCMOS33 } [get_ports { s_out[6] }]; # JB1_N
set_property -dict { PACKAGE_PIN K14 IOSTANDARD LVCMOS33 } [get_ports { s_out[7] }]; # JB2_P