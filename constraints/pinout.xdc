# System Clock (148.5 MHz for 1080p60)
create_clock -period 6.734 -name sys_clk [get_ports clk]

# Input Delays (MIPI Rx)
set_input_delay -clock [get_clocks sys_clk] -min 1.0 [get_ports s_axis_tdata[*]]
set_input_delay -clock [get_clocks sys_clk] -max 2.5 [get_ports s_axis_tdata[*]]

# Pin Assignments (Zynq UltraScale+ ZCU102)
set_property PACKAGE_PIN AG14 [get_ports clk]
set_property IOSTANDARD LVCMOS18 [get_ports clk]

# Debugging LED
set_property PACKAGE_PIN AL12 [get_ports heart_beat_led]
set_property IOSTANDARD LVCMOS33 [get_ports heart_beat_led]

# NOTE: For custom carrier boards designed by TwinsGlow, 
# please import the specific 'tg_carrier_v2.xdc' file.
