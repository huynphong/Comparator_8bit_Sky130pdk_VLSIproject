# -----------------------------------------------------------
# LOAD CIRCUIT & LIBRARY
# -----------------------------------------------------------

# Load Liberty timing library
read_liberty $env(PDK_ROOT)/$env(PDK)/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Load gate-level netlist
read_verilog ../xschem/COM_4bit.v
link_design COM_4bit

# load parasitics (post-layout only)
# read_spef COM_4bit.spef

# for activity factor
# read_vcd ../iverilog/COM_4bit.vcd -scope COM_4bit_tb/x1

# -----------------------------------------------------------
# CONSTRAINTS
# -----------------------------------------------------------

# Virtual clock for combinational circuit
# clock period 10ns ~ 100 MHz
create_clock -name clk -period 10.0

# Input constraints
set_input_delay -max 0.0 -clock clk [get_ports {A[*] B[*] CIN}]
set_input_delay -min 0.0 -clock clk [get_ports {A[*] B[*] CIN}]

# Output constraints
set_output_delay -max 0.2 -clock clk [get_ports {GT EQ LT}]
set_output_delay -min -0.02 -clock clk [get_ports {GT EQ LT}]

# Driving cell & load
set_driving_cell -cell sky130_fd_sc_hd__inv_2 -pin Y [get_ports {A[*] B[*] CIN}]
set_load 0.01 [get_ports {GT EQ LT}]

# -----------------------------------------------------------
# ANALYSIS
# -----------------------------------------------------------

report_units
report_checks -path_delay max -fields {slew cap input fanout} -format full_clock_expanded
report_checks -path_delay min -fields {slew cap input fanout} -format full_clock_expanded
report_tns
report_wns
report_power

exit
