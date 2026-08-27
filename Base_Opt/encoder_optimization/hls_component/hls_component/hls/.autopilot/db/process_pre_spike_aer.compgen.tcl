# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_mac_muladd_14s_11ns_20ns_24_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_process_pre_spike_aer_CONNECTION_TABLE_src_id_start_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_process_pre_spike_aer_CONNECTION_TABLE_weight_offset_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_process_pre_spike_aer_CONNECTION_TABLE_dst_size_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_process_pre_spike_aer_CONNECTION_TABLE_dst_id_start_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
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
    id 79 \
    name pre_traces \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename pre_traces \
    op interface \
    ports { pre_traces_address0 { O 13 vector } pre_traces_ce0 { O 1 bit } pre_traces_q0 { I 8 vector } pre_traces_address1 { O 13 vector } pre_traces_ce1 { O 1 bit } pre_traces_we1 { O 1 bit } pre_traces_d1 { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'pre_traces'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 80 \
    name CONNECTION_TABLE_src_size \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename CONNECTION_TABLE_src_size \
    op interface \
    ports { CONNECTION_TABLE_src_size_address0 { O 3 vector } CONNECTION_TABLE_src_size_ce0 { O 1 bit } CONNECTION_TABLE_src_size_q0 { I 11 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'CONNECTION_TABLE_src_size'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 81 \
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
    id 82 \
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
    id 75 \
    name pre_id \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_pre_id \
    op interface \
    ports { pre_id { I 13 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 76 \
    name params_a_minus_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_params_a_minus_val \
    op interface \
    ports { params_a_minus_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 77 \
    name params_learning_rate_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_params_learning_rate_val \
    op interface \
    ports { params_learning_rate_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 78 \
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
    id 83 \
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
    id 84 \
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
    id 85 \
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
    id 86 \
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
    id 87 \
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
    id 88 \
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
    id 89 \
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
    id 90 \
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


