# clk input
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

# reset button
set_property PACKAGE_PIN V17 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

# spin button
set_property PACKAGE_PIN U18 [get_ports button_to_spin]
set_property IOSTANDARD LVCMOS33 [get_ports button_to_spin]

# led for winner
set_property PACKAGE_PIN U16 [get_ports led_winner]
set_property IOSTANDARD LVCMOS33 [get_ports led_winner]

# slot1 leds (4-bit output)
set_property PACKAGE_PIN E19 [get_ports {slot1[0]}]
set_property PACKAGE_PIN U19 [get_ports {slot1[1]}]
set_property PACKAGE_PIN V19 [get_ports {slot1[2]}]
set_property PACKAGE_PIN W18 [get_ports {slot1[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {slot1[*]}]

# slot2 leds (4-bit output)
set_property PACKAGE_PIN U15 [get_ports {slot2[0]}]
set_property PACKAGE_PIN U14 [get_ports {slot2[1]}]
set_property PACKAGE_PIN V14 [get_ports {slot2[2]}]
set_property PACKAGE_PIN V13 [get_ports {slot2[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {slot2[*]}]

# slot3 leds (4-bit output)
set_property PACKAGE_PIN V3  [get_ports {slot3[0]}]
set_property PACKAGE_PIN W3  [get_ports {slot3[1]}]
set_property PACKAGE_PIN U3  [get_ports {slot3[2]}]
set_property PACKAGE_PIN P3  [get_ports {slot3[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {slot3[*]}]

# fsm debug leds
set_property PACKAGE_PIN P1 [get_ports {debug_state[0]}]
set_property PACKAGE_PIN L1 [get_ports {debug_state[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {debug_state[*]}]

# cpu write enable debug led
set_property PACKAGE_PIN N3 [get_ports cpu_W]
set_property IOSTANDARD LVCMOS33 [get_ports cpu_W]
