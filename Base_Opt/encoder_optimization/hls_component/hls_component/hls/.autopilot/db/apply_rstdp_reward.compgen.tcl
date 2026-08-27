# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_sparsemux_7_2_2_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_mac_muladd_11ns_10ns_20ns_21_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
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
    id 164 \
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
    id 165 \
    name pre_eligibility \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename pre_eligibility \
    op interface \
    ports { pre_eligibility_address0 { O 13 vector } pre_eligibility_ce0 { O 1 bit } pre_eligibility_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'pre_eligibility'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 166 \
    name post_eligibility \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename post_eligibility \
    op interface \
    ports { post_eligibility_address0 { O 13 vector } post_eligibility_ce0 { O 1 bit } post_eligibility_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'post_eligibility'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 167 \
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
    id 160 \
    name reward_signal \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_reward_signal \
    op interface \
    ports { reward_signal { I 8 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 161 \
    name params_rstdp_enable_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_params_rstdp_enable_val \
    op interface \
    ports { params_rstdp_enable_val { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 162 \
    name params_reward_scale_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_params_reward_scale_val \
    op interface \
    ports { params_reward_scale_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 163 \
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
    id 168 \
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
    id 169 \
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
    id 170 \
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
    id 171 \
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
    id 172 \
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
    id 173 \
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
    id 174 \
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
    id 175 \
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


