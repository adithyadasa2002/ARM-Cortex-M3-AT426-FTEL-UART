
# 125 MHz system clock
set_property PACKAGE_PIN H16 [get_ports clk_125mhz]
set_property IOSTANDARD LVCMOS33 [get_ports clk_125mhz]
create_clock -period 8.000 -name clk_125mhz [get_ports clk_125mhz]

# Reset button BTN0
set_property PACKAGE_PIN D19 [get_ports reset_btn]
set_property IOSTANDARD LVCMOS33 [get_ports reset_btn]

# UART TX - PMOD JB pin 2
set_property PACKAGE_PIN Y14 [get_ports uart_tx]
set_property IOSTANDARD LVCMOS33 [get_ports uart_tx]

