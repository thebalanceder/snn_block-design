# Fix the project top after adding the SNN wrapper into the block design.
#
# Run from Vivado Tcl Console:
#   source C:/Users/USER-PC/kv_master/fix_top_to_bd_wrapper.tcl

if {[string equal [current_project -quiet] ""]} {
    open_project C:/Users/USER-PC/kv_master/kv_master.xpr
}

set bd_file [get_files -quiet design_1.bd]
if {[llength $bd_file] == 0} {
    error "design_1.bd was not found in the project"
}

set_property used_in_synthesis true $bd_file
set_property used_in_implementation true $bd_file
set_property used_in_simulation true $bd_file

open_bd_design [lindex $bd_file 0]

set snn_irq_pin [get_bd_pins -quiet /snn_top_wrapper_0/interrupt]
set ps_irq_pin [get_bd_pins -quiet /zynq_ultra_ps_e_0/pl_ps_irq0]
if {[llength $snn_irq_pin] && [llength $ps_irq_pin]} {
    set snn_irq_pin [lindex $snn_irq_pin 0]
    set ps_irq_pin [lindex $ps_irq_pin 0]

    set snn_old_net [get_bd_nets -quiet -of_objects $snn_irq_pin]
    if {[llength $snn_old_net]} {
        catch {disconnect_bd_net [lindex $snn_old_net 0] $snn_irq_pin}
    }

    set ps_old_net [get_bd_nets -quiet -of_objects $ps_irq_pin]
    if {[llength $ps_old_net]} {
        catch {disconnect_bd_net [lindex $ps_old_net 0] $ps_irq_pin}
    }

    set external_irq_ports [get_bd_ports -quiet {interrupt_1 PL_IRQ}]
    if {[llength $external_irq_ports]} {
        delete_bd_objs $external_irq_ports
    }

    connect_bd_net -net snn_top_wrapper_0_interrupt $snn_irq_pin $ps_irq_pin
}

validate_bd_design
save_bd_design
generate_target all $bd_file
make_wrapper -files $bd_file -top -import

set generated_wrapper "C:/Users/USER-PC/kv_master/kv_master.gen/sources_1/bd/design_1/hdl/design_1_wrapper.v"
set imported_wrapper "C:/Users/USER-PC/kv_master/kv_master.srcs/sources_1/imports/hdl/design_1_wrapper.v"
if {[file exists $generated_wrapper]} {
    file copy -force $generated_wrapper $imported_wrapper
    if {[llength [get_files -quiet $imported_wrapper]] == 0} {
        add_files -norecurse $imported_wrapper
    }
}

update_compile_order -fileset sources_1

set_property top design_1_wrapper [current_fileset]
set_property top_lib xil_defaultlib [current_fileset]

if {[llength [get_runs synth_1]]} {
    reset_run synth_1
}
if {[llength [get_runs impl_1]]} {
    reset_run impl_1
}

save_project

puts ""
puts "Fixed: project top is now design_1_wrapper."
puts "Next: launch synthesis/implementation again."
