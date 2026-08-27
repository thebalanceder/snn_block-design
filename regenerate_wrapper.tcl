# Regenerate snn_top_wrapper IP and reconnect in BD
# Run this in the Vivado Tcl Console

# 1. Delete stale IP output products
delete_ip -quiet design_1_snn_top_wrapper_0_0

# 2. Remove block from BD canvas
remove_bd_cell /snn_top_wrapper_0

# 3. Re-add the module
add_module snn_top_wrapper

# 4. Create PL_IRQ port if it doesn't exist
if {[llength [get_bd_ports PL_IRQ]] == 0} {
    create_bd_port -dir O -from 0 -to 0 PL_IRQ
}

# 5. Create and connect AXI interface net
create_bd_intf_net -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 snn_axi_net
connect_bd_intf_net [get_bd_intf_nets snn_axi_net] [get_bd_intf_pins /axi_smc/M00_AXI]
connect_bd_intf_net [get_bd_intf_nets snn_axi_net] [get_bd_intf_pins /snn_top_wrapper_0/s_axi_ctrl]

# 6. Connect clock
connect_bd_net [get_bd_nets zynq_ultra_ps_e_0_pl_clk0] [get_bd_pins /snn_top_wrapper_0/ap_clk]

# 7. Connect reset
connect_bd_net [get_bd_nets rst_ps8_0_99M_peripheral_aresetn] [get_bd_pins /snn_top_wrapper_0/ap_rst_n]

# 8. Connect interrupt
connect_bd_net [get_bd_pins /snn_top_wrapper_0/interrupt] [get_bd_ports /PL_IRQ]

# 9. Reassign addresses
assign_bd_address [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs /snn_top_wrapper_0/s_axi_ctrl/Reg] 0xA0000000

# 10. Validate
validate_bd_design
regen_all_bd_layouts
save_bd_design

# 11. Reset runs
reset_run synth_1
reset_run impl_1

puts "Done - wrapper reconnected"
