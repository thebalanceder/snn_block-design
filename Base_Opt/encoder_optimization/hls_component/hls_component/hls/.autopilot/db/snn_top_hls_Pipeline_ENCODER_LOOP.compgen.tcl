# This script segment is generated automatically by AutoPilot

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
    id 40 \
    name p_ZL13encoder_frame_0 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename p_ZL13encoder_frame_0 \
    op interface \
    ports { p_ZL13encoder_frame_0_address0 { O 9 vector } p_ZL13encoder_frame_0_ce0 { O 1 bit } p_ZL13encoder_frame_0_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZL13encoder_frame_0'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 41 \
    name p_ZL17encoder_phase_acc_0 \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename p_ZL17encoder_phase_acc_0 \
    op interface \
    ports { p_ZL17encoder_phase_acc_0_address0 { O 9 vector } p_ZL17encoder_phase_acc_0_ce0 { O 1 bit } p_ZL17encoder_phase_acc_0_q0 { I 16 vector } p_ZL17encoder_phase_acc_0_address1 { O 9 vector } p_ZL17encoder_phase_acc_0_ce1 { O 1 bit } p_ZL17encoder_phase_acc_0_we1 { O 1 bit } p_ZL17encoder_phase_acc_0_d1 { O 16 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZL17encoder_phase_acc_0'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 42 \
    name p_ZL13encoder_frame_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename p_ZL13encoder_frame_1 \
    op interface \
    ports { p_ZL13encoder_frame_1_address0 { O 9 vector } p_ZL13encoder_frame_1_ce0 { O 1 bit } p_ZL13encoder_frame_1_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZL13encoder_frame_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 43 \
    name p_ZL17encoder_phase_acc_1 \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename p_ZL17encoder_phase_acc_1 \
    op interface \
    ports { p_ZL17encoder_phase_acc_1_address0 { O 9 vector } p_ZL17encoder_phase_acc_1_ce0 { O 1 bit } p_ZL17encoder_phase_acc_1_q0 { I 16 vector } p_ZL17encoder_phase_acc_1_address1 { O 9 vector } p_ZL17encoder_phase_acc_1_ce1 { O 1 bit } p_ZL17encoder_phase_acc_1_we1 { O 1 bit } p_ZL17encoder_phase_acc_1_d1 { O 16 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'p_ZL17encoder_phase_acc_1'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 27 \
    name encoder_spike_counter_flag_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spike_counter_flag_2 \
    op interface \
    ports { encoder_spike_counter_flag_2 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 28 \
    name encoder_spike_counter_new_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spike_counter_new_2 \
    op interface \
    ports { encoder_spike_counter_new_2 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 29 \
    name encoder_spike_counter_loc_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spike_counter_loc_2 \
    op interface \
    ports { encoder_spike_counter_loc_2 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 30 \
    name encoder_config_num_channels \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_config_num_channels \
    op interface \
    ports { encoder_config_num_channels { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 31 \
    name encoder_config_delta_decay \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_config_delta_decay \
    op interface \
    ports { encoder_config_delta_decay { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 32 \
    name encoder_config_delta_threshold \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_config_delta_threshold \
    op interface \
    ports { encoder_config_delta_threshold { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 33 \
    name encoder_spikes \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spikes \
    op interface \
    ports { encoder_spikes_din { O 41 vector } encoder_spikes_full_n { I 1 bit } encoder_spikes_write { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 34 \
    name time_r \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_time_r \
    op interface \
    ports { time_r { I 11 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 35 \
    name encoder_config_default_weight \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_config_default_weight \
    op interface \
    ports { encoder_config_default_weight { I 8 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 36 \
    name empty \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty \
    op interface \
    ports { empty { I 4 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 37 \
    name encoder_spike_counter_flag_3_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spike_counter_flag_3_out \
    op interface \
    ports { encoder_spike_counter_flag_3_out { O 1 vector } encoder_spike_counter_flag_3_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 38 \
    name encoder_spike_counter_new_3_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spike_counter_new_3_out \
    op interface \
    ports { encoder_spike_counter_new_3_out { O 32 vector } encoder_spike_counter_new_3_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 39 \
    name encoder_spike_counter_loc_3_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_encoder_spike_counter_loc_3_out \
    op interface \
    ports { encoder_spike_counter_loc_3_out { O 32 vector } encoder_spike_counter_loc_3_out_ap_vld { O 1 bit } } \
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


