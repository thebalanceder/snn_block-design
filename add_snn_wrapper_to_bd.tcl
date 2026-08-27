# add_snn_wrapper_to_bd.tcl
# Run from Vivado TCL console:
#   source add_snn_wrapper_to_bd.tcl
#
# This script adds snn_top_wrapper to the Block Design and connects all ports.

# =========================================================================
# Open project and BD
# =========================================================================
open_project C:/Users/USER-PC/kv_master/kv_master.xpr
current_project kv_master_1
open_bd_design {/design_1}

# =========================================================================
# Step 1: Create PL_IRQ[0] output port on Zynq
# =========================================================================
# PSU__USE__IRQ0=1 is already set; expose the port
create_bd_port -dir O -from 0 -to 0 PL_IRQ

# =========================================================================
# Step 2: Add the wrapper module to the BD
# =========================================================================
add_module snn_top_wrapper

# =========================================================================
# Step 3: Connect AXI Lite interface
#    axi_smc/M00_AXI (Master) <-> snn_top_wrapper/s_axi_ctrl (Slave)
# =========================================================================
create_bd_intf_net -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 snn_axi_net
connect_bd_intf_net [get_bd_intf_nets snn_axi_net] \
    [get_bd_intf_pins /axi_smc/M00_AXI]
connect_bd_intf_net [get_bd_intf_nets snn_axi_net] \
    [get_bd_intf_pins /snn_top_wrapper/s_axi_ctrl]

# =========================================================================
# Step 4: Connect clock
# =========================================================================
connect_bd_net [get_bd_nets zynq_ultra_ps_e_0_pl_clk0] \
    [get_bd_pins /snn_top_wrapper/ap_clk]

# =========================================================================
# Step 5: Connect reset
# =========================================================================
connect_bd_net [get_bd_nets rst_ps8_0_99M_peripheral_aresetn] \
    [get_bd_pins /snn_top_wrapper/ap_rst_n]

# =========================================================================
# Step 6: Connect interrupt
#    snn_top_wrapper/interrupt <-> PL_IRQ[0]
# =========================================================================
connect_bd_net [get_bd_pins /snn_top_wrapper/interrupt] \
    [get_bd_ports /PL_IRQ]

# =========================================================================
# Step 7: Assign address 0xA0000000 (64K register space)
# =========================================================================
assign_bd_address [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] \
    [get_bd_addr_segs /snn_top_wrapper/s_axi_ctrl/Reg] \
    0xA0000000

# =========================================================================
# Step 8: Validate and regenerate
# =========================================================================
validate_bd_design
regen_all_bd_layouts
save_bd_design

puts ""
puts "=========================================="
puts "  SNN Wrapper Added to Block Design"
puts "=========================================="
puts ""
puts "Connections made:"
puts "  AXI Lite:   axi_smc/M00_AXI    <-> snn_top_wrapper/s_axi_ctrl"
puts "  Clock:      pl_clk0            <-> snn_top_wrapper/ap_clk"
puts "  Reset:      aresetn            <-> snn_top_wrapper/ap_rst_n"
puts "  Interrupt:  PL_IRQ[0]          <-> snn_top_wrapper/interrupt"
puts ""
puts "Address: 0xA0000000 (64K)"
puts ""
puts "Next steps:"
puts "  1. Open BD GUI to verify visually"
puts "  2. Run: generate_target all [get_ips]"
puts "  3. Run: synth_design"
puts "  4. Export hardware (.xsa) for Petalinux"
