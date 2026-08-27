# This script segment is generated automatically by AutoPilot

set name snn_top_hls_mul_8s_8s_16_3_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {dsp} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler snn_top_hls_sparsemux_9_3_7_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


set name snn_top_hls_mul_7s_16s_23_3_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {dsp} LATENCY 2 ALLOW_PRAGMA 1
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
    id 146 \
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
    id 147 \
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
    id 135 \
    name add_ln452 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_add_ln452 \
    op interface \
    ports { add_ln452 { I 21 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 136 \
    name add_ln441_1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_add_ln441_1 \
    op interface \
    ports { add_ln441_1 { I 21 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 137 \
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
    id 138 \
    name pre_elig_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_pre_elig_cast \
    op interface \
    ports { pre_elig_cast { I 8 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 139 \
    name shift_sel \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_shift_sel \
    op interface \
    ports { shift_sel { I 2 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 140 \
    name sext_ln437 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln437 \
    op interface \
    ports { sext_ln437 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 141 \
    name empty_80 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty_80 \
    op interface \
    ports { empty_80 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 142 \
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
    id 143 \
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
    id 144 \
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
    id 145 \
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
    id 148 \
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
    id 149 \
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
    id 150 \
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
    id 151 \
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
    id 152 \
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
    id 153 \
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
    id 154 \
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
    id 155 \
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


