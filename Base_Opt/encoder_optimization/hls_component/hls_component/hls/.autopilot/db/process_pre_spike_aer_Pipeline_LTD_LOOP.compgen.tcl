# This script segment is generated automatically by AutoPilot

set name snn_top_hls_mul_4ns_8ns_12_3_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {dsp} LATENCY 2 ALLOW_PRAGMA 1
}


set name snn_top_hls_mul_12ns_16s_28_4_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {dsp} LATENCY 3 ALLOW_PRAGMA 1
}


set name snn_top_hls_mul_12s_16s_28_4_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {dsp} LATENCY 3 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 59 \
    name post_traces \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename post_traces \
    op interface \
    ports { post_traces_address0 { O 13 vector } post_traces_ce0 { O 1 bit } post_traces_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'post_traces'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 60 \
    name weight_memory \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename weight_memory \
    op interface \
    ports { weight_memory_address0 { O 20 vector } weight_memory_ce0 { O 1 bit } weight_memory_we0 { O 1 bit } weight_memory_d0 { O 4 vector } weight_memory_address1 { O 20 vector } weight_memory_ce1 { O 1 bit } weight_memory_q1 { I 4 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'weight_memory'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 50 \
    name base_offset \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_base_offset \
    op interface \
    ports { base_offset { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 51 \
    name add_ln266_1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_add_ln266_1 \
    op interface \
    ports { add_ln266_1 { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 52 \
    name CONNECTION_TABLE_dst_id_start_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_CONNECTION_TABLE_dst_id_start_load \
    op interface \
    ports { CONNECTION_TABLE_dst_id_start_load { I 13 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 53 \
    name params_a_minus_val_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_params_a_minus_val_cast \
    op interface \
    ports { params_a_minus_val_cast { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 54 \
    name params_learning_rate_val_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_params_learning_rate_val_cast \
    op interface \
    ports { params_learning_rate_val_cast { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 55 \
    name learn_weight_ready \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_weight_ready \
    op interface \
    ports { learn_weight_ready { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 56 \
    name pre_id \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_pre_id \
    op interface \
    ports { pre_id { I 7 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 57 \
    name src_group \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_src_group \
    op interface \
    ports { src_group { I 4 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 58 \
    name empty \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty \
    op interface \
    ports { empty { I 2 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 61 \
    name learn_bridge_valid \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_valid \
    op interface \
    ports { learn_bridge_valid_i { I 1 vector } learn_bridge_valid_o { O 1 vector } learn_bridge_valid_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 62 \
    name learn_bridge_group \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_group \
    op interface \
    ports { learn_bridge_group { O 4 vector } learn_bridge_group_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 63 \
    name learn_bridge_src \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_src \
    op interface \
    ports { learn_bridge_src { O 7 vector } learn_bridge_src_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 64 \
    name learn_bridge_dst \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_dst \
    op interface \
    ports { learn_bridge_dst { O 7 vector } learn_bridge_dst_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 65 \
    name learn_bridge_data \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_data \
    op interface \
    ports { learn_bridge_data { O 4 vector } learn_bridge_data_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 66 \
    name learn_bridge_exc \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_exc \
    op interface \
    ports { learn_bridge_exc { O 1 vector } learn_bridge_exc_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 67 \
    name learn_bridge_is_inter \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_is_inter \
    op interface \
    ports { learn_bridge_is_inter { O 1 vector } learn_bridge_is_inter_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 68 \
    name learn_bridge_dst_group \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_learn_bridge_dst_group \
    op interface \
    ports { learn_bridge_dst_group { O 4 vector } learn_bridge_dst_group_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName snn_top_hls_flow_control_loop_pipe_sequential_init_U
set CompName snn_top_hls_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix snn_top_hls_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


