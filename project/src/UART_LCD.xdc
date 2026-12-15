
set_property PACKAGE_PIN B6 [get_ports i_Clock]
create_clock -period 20.000 -name i_Clock [get_ports i_Clock]

set_property PACKAGE_PIN K6 [get_ports i_Rst]

## USB to Serial (USB_RXD0 / USB_TXD0)
set_property PACKAGE_PIN C6 [get_ports i_RX_Serial]
set_property PACKAGE_PIN F6 [get_ports o_TX_Serial]

## LED : o_RX_Byte[7]=LED1(MSB) ... o_RX_Byte[0]=LED8(LSB)
set_property PACKAGE_PIN L4 [get_ports {o_RX_Byte[7]}]
set_property PACKAGE_PIN M4 [get_ports {o_RX_Byte[6]}]
set_property PACKAGE_PIN M2 [get_ports {o_RX_Byte[5]}]
set_property PACKAGE_PIN N7 [get_ports {o_RX_Byte[4]}]
set_property PACKAGE_PIN M7 [get_ports {o_RX_Byte[3]}]
set_property PACKAGE_PIN M3 [get_ports {o_RX_Byte[2]}]
set_property PACKAGE_PIN M1 [get_ports {o_RX_Byte[1]}]
set_property PACKAGE_PIN N5 [get_ports {o_RX_Byte[0]}]

## Button : i_Button[8]=SW1(KEY01) ... i_Button[0]=SW9(KEY09)
set_property PACKAGE_PIN K4 [get_ports {i_Button[8]}]
set_property PACKAGE_PIN N8 [get_ports {i_Button[7]}]
set_property PACKAGE_PIN N4 [get_ports {i_Button[6]}]
set_property PACKAGE_PIN N1 [get_ports {i_Button[5]}]
set_property PACKAGE_PIN P6 [get_ports {i_Button[4]}]
set_property PACKAGE_PIN N6 [get_ports {i_Button[3]}]
set_property PACKAGE_PIN L5 [get_ports {i_Button[2]}]
set_property PACKAGE_PIN J2 [get_ports {i_Button[1]}]
set_property PACKAGE_PIN K2 [get_ports {i_Button[0]}]


set_property PACKAGE_PIN G6 [get_ports lcd_rs]
set_property PACKAGE_PIN D6 [get_ports lcd_rw]
set_property PACKAGE_PIN A6 [get_ports lcd_e]
set_property PACKAGE_PIN D1 [get_ports {lcd_data[7]}]
set_property PACKAGE_PIN C1 [get_ports {lcd_data[6]}]
set_property PACKAGE_PIN C5 [get_ports {lcd_data[5]}]
set_property PACKAGE_PIN A2 [get_ports {lcd_data[4]}]
set_property PACKAGE_PIN D4 [get_ports {lcd_data[3]}]
set_property PACKAGE_PIN C3 [get_ports {lcd_data[2]}]
set_property PACKAGE_PIN B2 [get_ports {lcd_data[1]}]
set_property PACKAGE_PIN A4 [get_ports {lcd_data[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports *]
