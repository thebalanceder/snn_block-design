





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_run_encoder_once (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        config_encoding_type_val,
        config_two_neuron_enable_val,
        config_baseline_val,
        config_rate_scale_val,
        config_latency_window_val,
        config_delta_threshold_val,
        config_delta_decay_val,
        config_num_channels_val,
        config_default_weight_val,
        time_r,
        encoder_spikes_din,
        encoder_spikes_full_n,
        encoder_spikes_write,
        encoder_frame_loaded,
        latency_window_counter_i,
        latency_window_counter_o,
        latency_window_counter_o_ap_vld,
        p_ZL13encoder_frame_0_address0,
        p_ZL13encoder_frame_0_ce0,
        p_ZL13encoder_frame_0_q0,
        encoder_spike_counter_i,
        encoder_spike_counter_o,
        encoder_spike_counter_o_ap_vld,
        p_ZL22encoder_temporal_fired_1_address0,
        p_ZL22encoder_temporal_fired_1_ce0,
        p_ZL22encoder_temporal_fired_1_q0,
        p_ZL22encoder_temporal_fired_1_address1,
        p_ZL22encoder_temporal_fired_1_ce1,
        p_ZL22encoder_temporal_fired_1_we1,
        p_ZL22encoder_temporal_fired_1_d1,
        p_ZL22encoder_temporal_fired_1_q1,
        p_ZL22encoder_temporal_fired_0_address0,
        p_ZL22encoder_temporal_fired_0_ce0,
        p_ZL22encoder_temporal_fired_0_q0,
        p_ZL22encoder_temporal_fired_0_address1,
        p_ZL22encoder_temporal_fired_0_ce1,
        p_ZL22encoder_temporal_fired_0_we1,
        p_ZL22encoder_temporal_fired_0_d1,
        p_ZL22encoder_temporal_fired_0_q1,
        p_ZL22encoder_temporal_start_0_address0,
        p_ZL22encoder_temporal_start_0_ce0,
        p_ZL22encoder_temporal_start_0_q0,
        p_ZL22encoder_temporal_start_0_address1,
        p_ZL22encoder_temporal_start_0_ce1,
        p_ZL22encoder_temporal_start_0_we1,
        p_ZL22encoder_temporal_start_0_d1,
        p_ZL22encoder_temporal_start_1_address0,
        p_ZL22encoder_temporal_start_1_ce0,
        p_ZL22encoder_temporal_start_1_q0,
        p_ZL22encoder_temporal_start_1_address1,
        p_ZL22encoder_temporal_start_1_ce1,
        p_ZL22encoder_temporal_start_1_we1,
        p_ZL22encoder_temporal_start_1_d1,
        p_ZL17encoder_phase_acc_1_address0,
        p_ZL17encoder_phase_acc_1_ce0,
        p_ZL17encoder_phase_acc_1_q0,
        p_ZL17encoder_phase_acc_1_address1,
        p_ZL17encoder_phase_acc_1_ce1,
        p_ZL17encoder_phase_acc_1_we1,
        p_ZL17encoder_phase_acc_1_d1,
        p_ZL17encoder_phase_acc_0_address0,
        p_ZL17encoder_phase_acc_0_ce0,
        p_ZL17encoder_phase_acc_0_q0,
        p_ZL17encoder_phase_acc_0_address1,
        p_ZL17encoder_phase_acc_0_ce1,
        p_ZL17encoder_phase_acc_0_we1,
        p_ZL17encoder_phase_acc_0_d1,
        p_ZL13encoder_frame_1_address0,
        p_ZL13encoder_frame_1_ce0,
        p_ZL13encoder_frame_1_q0
);

parameter    ap_ST_fsm_state1 = 3'd1;
parameter    ap_ST_fsm_state2 = 3'd2;
parameter    ap_ST_fsm_state3 = 3'd4;

input   ap_clk;
input   ap_rst;
input   ap_start;
output   ap_done;
output   ap_idle;
output   ap_ready;
input  [3:0] config_encoding_type_val;
input  [0:0] config_two_neuron_enable_val;
input  [7:0] config_baseline_val;
input  [15:0] config_rate_scale_val;
input  [15:0] config_latency_window_val;
input  [15:0] config_delta_threshold_val;
input  [15:0] config_delta_decay_val;
input  [15:0] config_num_channels_val;
input  [7:0] config_default_weight_val;
input  [31:0] time_r;
output  [40:0] encoder_spikes_din;
input   encoder_spikes_full_n;
output   encoder_spikes_write;
input  [0:0] encoder_frame_loaded;
input  [15:0] latency_window_counter_i;
output  [15:0] latency_window_counter_o;
output   latency_window_counter_o_ap_vld;
output  [8:0] p_ZL13encoder_frame_0_address0;
output   p_ZL13encoder_frame_0_ce0;
input  [7:0] p_ZL13encoder_frame_0_q0;
input  [31:0] encoder_spike_counter_i;
output  [31:0] encoder_spike_counter_o;
output   encoder_spike_counter_o_ap_vld;
output  [8:0] p_ZL22encoder_temporal_fired_1_address0;
output   p_ZL22encoder_temporal_fired_1_ce0;
input  [0:0] p_ZL22encoder_temporal_fired_1_q0;
output  [8:0] p_ZL22encoder_temporal_fired_1_address1;
output   p_ZL22encoder_temporal_fired_1_ce1;
output   p_ZL22encoder_temporal_fired_1_we1;
output  [0:0] p_ZL22encoder_temporal_fired_1_d1;
input  [0:0] p_ZL22encoder_temporal_fired_1_q1;
output  [8:0] p_ZL22encoder_temporal_fired_0_address0;
output   p_ZL22encoder_temporal_fired_0_ce0;
input  [0:0] p_ZL22encoder_temporal_fired_0_q0;
output  [8:0] p_ZL22encoder_temporal_fired_0_address1;
output   p_ZL22encoder_temporal_fired_0_ce1;
output   p_ZL22encoder_temporal_fired_0_we1;
output  [0:0] p_ZL22encoder_temporal_fired_0_d1;
input  [0:0] p_ZL22encoder_temporal_fired_0_q1;
output  [8:0] p_ZL22encoder_temporal_start_0_address0;
output   p_ZL22encoder_temporal_start_0_ce0;
input  [31:0] p_ZL22encoder_temporal_start_0_q0;
output  [8:0] p_ZL22encoder_temporal_start_0_address1;
output   p_ZL22encoder_temporal_start_0_ce1;
output   p_ZL22encoder_temporal_start_0_we1;
output  [31:0] p_ZL22encoder_temporal_start_0_d1;
output  [8:0] p_ZL22encoder_temporal_start_1_address0;
output   p_ZL22encoder_temporal_start_1_ce0;
input  [31:0] p_ZL22encoder_temporal_start_1_q0;
output  [8:0] p_ZL22encoder_temporal_start_1_address1;
output   p_ZL22encoder_temporal_start_1_ce1;
output   p_ZL22encoder_temporal_start_1_we1;
output  [31:0] p_ZL22encoder_temporal_start_1_d1;
output  [8:0] p_ZL17encoder_phase_acc_1_address0;
output   p_ZL17encoder_phase_acc_1_ce0;
input  [15:0] p_ZL17encoder_phase_acc_1_q0;
output  [8:0] p_ZL17encoder_phase_acc_1_address1;
output   p_ZL17encoder_phase_acc_1_ce1;
output   p_ZL17encoder_phase_acc_1_we1;
output  [15:0] p_ZL17encoder_phase_acc_1_d1;
output  [8:0] p_ZL17encoder_phase_acc_0_address0;
output   p_ZL17encoder_phase_acc_0_ce0;
input  [15:0] p_ZL17encoder_phase_acc_0_q0;
output  [8:0] p_ZL17encoder_phase_acc_0_address1;
output   p_ZL17encoder_phase_acc_0_ce1;
output   p_ZL17encoder_phase_acc_0_we1;
output  [15:0] p_ZL17encoder_phase_acc_0_d1;
output  [8:0] p_ZL13encoder_frame_1_address0;
output   p_ZL13encoder_frame_1_ce0;
input  [7:0] p_ZL13encoder_frame_1_q0;

reg ap_done;
reg ap_idle;
reg ap_ready;
reg[15:0] latency_window_counter_o;
reg latency_window_counter_o_ap_vld;
reg[31:0] encoder_spike_counter_o;

(* fsm_encoding = "none" *) reg   [2:0] ap_CS_fsm;
wire    ap_CS_fsm_state1;
wire   [0:0] encoder_frame_loaded_load_load_fu_196_p1;
wire   [0:0] latency_window_reset_fu_222_p2;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_done;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_idle;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_ready;
wire   [40:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spikes_din;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spikes_write;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_0_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_0_ce0;
wire   [31:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o_ap_vld;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_ce0;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_address1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_ce1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_we1;
wire   [0:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_d1;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_ce0;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_address1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_ce1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_we1;
wire   [0:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_d1;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_ce0;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_address1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_ce1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_we1;
wire   [31:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_d1;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_ce0;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_address1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_ce1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_we1;
wire   [31:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_d1;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_ce0;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_address1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_ce1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_we1;
wire   [15:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_d1;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_ce0;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_address1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_ce1;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_we1;
wire   [15:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_d1;
wire   [8:0] grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_1_address0;
wire    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_1_ce0;
reg   [0:0] latency_window_reset_1_reg_146;
wire   [0:0] and_ln182_fu_212_p2;
reg    grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start_reg;
wire    ap_CS_fsm_state2;
wire    ap_CS_fsm_state3;
reg    ap_block_state3_on_subcall_done;
reg   [31:0] encoder_spike_counter_o_reg;
wire   [15:0] select_ln187_fu_246_p3;
wire   [0:0] icmp_ln182_fu_200_p2;
wire   [0:0] icmp_ln182_1_fu_206_p2;
wire   [15:0] add_ln186_fu_228_p2;
wire   [0:0] icmp_ln187_fu_234_p2;
wire   [0:0] xor_ln187_fu_240_p2;
reg   [2:0] ap_NS_fsm;
reg    ap_ST_fsm_state1_blk;
wire    ap_ST_fsm_state2_blk;
reg    ap_ST_fsm_state3_blk;
reg    ap_condition_340;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 3'd1;
#0 grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start_reg = 1'b0;
end

snn_top_hls_run_encoder_once_Pipeline_ENCODER_LOOP grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst),
    .ap_start(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start),
    .ap_done(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_done),
    .ap_idle(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_idle),
    .ap_ready(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_ready),
    .encoder_spikes_din(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spikes_din),
    .encoder_spikes_full_n(encoder_spikes_full_n),
    .encoder_spikes_write(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spikes_write),
    .time_r(time_r),
    .config_num_channels_val(config_num_channels_val),
    .config_baseline_val(config_baseline_val),
    .config_encoding_type_val(config_encoding_type_val),
    .config_two_neuron_enable_val(config_two_neuron_enable_val),
    .zext_ln108(config_rate_scale_val),
    .config_default_weight_val(config_default_weight_val),
    .latency_window_reset_1(latency_window_reset_1_reg_146),
    .zext_ln137_13(config_latency_window_val),
    .config_delta_decay_val(config_delta_decay_val),
    .config_delta_threshold_val(config_delta_threshold_val),
    .p_ZL13encoder_frame_0_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_0_address0),
    .p_ZL13encoder_frame_0_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_0_ce0),
    .p_ZL13encoder_frame_0_q0(p_ZL13encoder_frame_0_q0),
    .encoder_spike_counter_i(encoder_spike_counter_i),
    .encoder_spike_counter_o(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o),
    .encoder_spike_counter_o_ap_vld(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o_ap_vld),
    .p_ZL22encoder_temporal_fired_1_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_address0),
    .p_ZL22encoder_temporal_fired_1_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_ce0),
    .p_ZL22encoder_temporal_fired_1_q0(p_ZL22encoder_temporal_fired_1_q0),
    .p_ZL22encoder_temporal_fired_1_address1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_address1),
    .p_ZL22encoder_temporal_fired_1_ce1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_ce1),
    .p_ZL22encoder_temporal_fired_1_we1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_we1),
    .p_ZL22encoder_temporal_fired_1_d1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_d1),
    .p_ZL22encoder_temporal_fired_1_q1(p_ZL22encoder_temporal_fired_1_q1),
    .p_ZL22encoder_temporal_fired_0_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_address0),
    .p_ZL22encoder_temporal_fired_0_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_ce0),
    .p_ZL22encoder_temporal_fired_0_q0(p_ZL22encoder_temporal_fired_0_q0),
    .p_ZL22encoder_temporal_fired_0_address1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_address1),
    .p_ZL22encoder_temporal_fired_0_ce1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_ce1),
    .p_ZL22encoder_temporal_fired_0_we1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_we1),
    .p_ZL22encoder_temporal_fired_0_d1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_d1),
    .p_ZL22encoder_temporal_fired_0_q1(p_ZL22encoder_temporal_fired_0_q1),
    .p_ZL22encoder_temporal_start_0_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_address0),
    .p_ZL22encoder_temporal_start_0_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_ce0),
    .p_ZL22encoder_temporal_start_0_q0(p_ZL22encoder_temporal_start_0_q0),
    .p_ZL22encoder_temporal_start_0_address1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_address1),
    .p_ZL22encoder_temporal_start_0_ce1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_ce1),
    .p_ZL22encoder_temporal_start_0_we1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_we1),
    .p_ZL22encoder_temporal_start_0_d1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_d1),
    .p_ZL22encoder_temporal_start_1_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_address0),
    .p_ZL22encoder_temporal_start_1_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_ce0),
    .p_ZL22encoder_temporal_start_1_q0(p_ZL22encoder_temporal_start_1_q0),
    .p_ZL22encoder_temporal_start_1_address1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_address1),
    .p_ZL22encoder_temporal_start_1_ce1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_ce1),
    .p_ZL22encoder_temporal_start_1_we1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_we1),
    .p_ZL22encoder_temporal_start_1_d1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_d1),
    .p_ZL17encoder_phase_acc_1_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_address0),
    .p_ZL17encoder_phase_acc_1_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_ce0),
    .p_ZL17encoder_phase_acc_1_q0(p_ZL17encoder_phase_acc_1_q0),
    .p_ZL17encoder_phase_acc_1_address1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_address1),
    .p_ZL17encoder_phase_acc_1_ce1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_ce1),
    .p_ZL17encoder_phase_acc_1_we1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_we1),
    .p_ZL17encoder_phase_acc_1_d1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_d1),
    .p_ZL17encoder_phase_acc_0_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_address0),
    .p_ZL17encoder_phase_acc_0_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_ce0),
    .p_ZL17encoder_phase_acc_0_q0(p_ZL17encoder_phase_acc_0_q0),
    .p_ZL17encoder_phase_acc_0_address1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_address1),
    .p_ZL17encoder_phase_acc_0_ce1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_ce1),
    .p_ZL17encoder_phase_acc_0_we1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_we1),
    .p_ZL17encoder_phase_acc_0_d1(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_d1),
    .p_ZL13encoder_frame_1_address0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_1_address0),
    .p_ZL13encoder_frame_1_ce0(grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_1_ce0),
    .p_ZL13encoder_frame_1_q0(p_ZL13encoder_frame_1_q0)
);

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_CS_fsm <= ap_ST_fsm_state1;
    end else begin
        ap_CS_fsm <= ap_NS_fsm;
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state2)) begin
            grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start_reg <= 1'b1;
        end else if ((grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_ready == 1'b1)) begin
            grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_condition_340)) begin
        if ((1'd0 == and_ln182_fu_212_p2)) begin
            latency_window_reset_1_reg_146 <= 1'd0;
        end else if ((1'd1 == and_ln182_fu_212_p2)) begin
            latency_window_reset_1_reg_146 <= latency_window_reset_fu_222_p2;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_state3) & (grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o_ap_vld == 1'b1) & (encoder_frame_loaded == 1'd1))) begin
        encoder_spike_counter_o_reg <= grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o;
    end
end

always @ (*) begin
    if ((ap_start == 1'b0)) begin
        ap_ST_fsm_state1_blk = 1'b1;
    end else begin
        ap_ST_fsm_state1_blk = 1'b0;
    end
end

assign ap_ST_fsm_state2_blk = 1'b0;

always @ (*) begin
    if ((1'b1 == ap_block_state3_on_subcall_done)) begin
        ap_ST_fsm_state3_blk = 1'b1;
    end else begin
        ap_ST_fsm_state3_blk = 1'b0;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_state3_on_subcall_done) & (1'b1 == ap_CS_fsm_state3)) | ((ap_start == 1'b0) & (1'b1 == ap_CS_fsm_state1)))) begin
        ap_done = 1'b1;
    end else begin
        ap_done = 1'b0;
    end
end

always @ (*) begin
    if (((ap_start == 1'b0) & (1'b1 == ap_CS_fsm_state1))) begin
        ap_idle = 1'b1;
    end else begin
        ap_idle = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state3_on_subcall_done) & (1'b1 == ap_CS_fsm_state3))) begin
        ap_ready = 1'b1;
    end else begin
        ap_ready = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state3) & (grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o_ap_vld == 1'b1) & (encoder_frame_loaded == 1'd1))) begin
        encoder_spike_counter_o = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o;
    end else begin
        encoder_spike_counter_o = encoder_spike_counter_o_reg;
    end
end

always @ (*) begin
    if (((1'd1 == and_ln182_fu_212_p2) & (1'b1 == ap_CS_fsm_state1) & (encoder_frame_loaded == 1'd1))) begin
        latency_window_counter_o = select_ln187_fu_246_p3;
    end else begin
        latency_window_counter_o = latency_window_counter_i;
    end
end

always @ (*) begin
    if (((ap_start == 1'b1) & (1'd1 == and_ln182_fu_212_p2) & (1'b1 == ap_CS_fsm_state1) & (encoder_frame_loaded == 1'd1))) begin
        latency_window_counter_o_ap_vld = 1'b1;
    end else begin
        latency_window_counter_o_ap_vld = 1'b0;
    end
end

always @ (*) begin
    case (ap_CS_fsm)
        ap_ST_fsm_state1 : begin
            if (((ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1) & (encoder_frame_loaded == 1'd1))) begin
                ap_NS_fsm = ap_ST_fsm_state2;
            end else if (((ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1) & (encoder_frame_loaded_load_load_fu_196_p1 == 1'd0))) begin
                ap_NS_fsm = ap_ST_fsm_state3;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state1;
            end
        end
        ap_ST_fsm_state2 : begin
            ap_NS_fsm = ap_ST_fsm_state3;
        end
        ap_ST_fsm_state3 : begin
            if (((1'b0 == ap_block_state3_on_subcall_done) & (1'b1 == ap_CS_fsm_state3))) begin
                ap_NS_fsm = ap_ST_fsm_state1;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state3;
            end
        end
        default : begin
            ap_NS_fsm = 'bx;
        end
    endcase
end

assign add_ln186_fu_228_p2 = (latency_window_counter_i + 16'd1);

assign and_ln182_fu_212_p2 = (icmp_ln182_fu_200_p2 & icmp_ln182_1_fu_206_p2);

assign ap_CS_fsm_state1 = ap_CS_fsm[32'd0];

assign ap_CS_fsm_state2 = ap_CS_fsm[32'd1];

assign ap_CS_fsm_state3 = ap_CS_fsm[32'd2];

always @ (*) begin
    ap_block_state3_on_subcall_done = ((grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_done == 1'b0) & (encoder_frame_loaded == 1'd1));
end

always @ (*) begin
    ap_condition_340 = ((ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1) & (encoder_frame_loaded == 1'd1));
end

assign encoder_frame_loaded_load_load_fu_196_p1 = encoder_frame_loaded;

assign encoder_spike_counter_o_ap_vld = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spike_counter_o_ap_vld;

assign encoder_spikes_din = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spikes_din;

assign encoder_spikes_write = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_encoder_spikes_write;

assign grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_ap_start_reg;

assign icmp_ln182_1_fu_206_p2 = ((config_latency_window_val != 16'd0) ? 1'b1 : 1'b0);

assign icmp_ln182_fu_200_p2 = ((config_encoding_type_val == 4'd2) ? 1'b1 : 1'b0);

assign icmp_ln187_fu_234_p2 = ((add_ln186_fu_228_p2 < config_latency_window_val) ? 1'b1 : 1'b0);

assign latency_window_reset_fu_222_p2 = ((latency_window_counter_i == 16'd0) ? 1'b1 : 1'b0);

assign p_ZL13encoder_frame_0_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_0_address0;

assign p_ZL13encoder_frame_0_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_0_ce0;

assign p_ZL13encoder_frame_1_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_1_address0;

assign p_ZL13encoder_frame_1_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL13encoder_frame_1_ce0;

assign p_ZL17encoder_phase_acc_0_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_address0;

assign p_ZL17encoder_phase_acc_0_address1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_address1;

assign p_ZL17encoder_phase_acc_0_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_ce0;

assign p_ZL17encoder_phase_acc_0_ce1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_ce1;

assign p_ZL17encoder_phase_acc_0_d1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_d1;

assign p_ZL17encoder_phase_acc_0_we1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_0_we1;

assign p_ZL17encoder_phase_acc_1_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_address0;

assign p_ZL17encoder_phase_acc_1_address1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_address1;

assign p_ZL17encoder_phase_acc_1_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_ce0;

assign p_ZL17encoder_phase_acc_1_ce1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_ce1;

assign p_ZL17encoder_phase_acc_1_d1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_d1;

assign p_ZL17encoder_phase_acc_1_we1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL17encoder_phase_acc_1_we1;

assign p_ZL22encoder_temporal_fired_0_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_address0;

assign p_ZL22encoder_temporal_fired_0_address1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_address1;

assign p_ZL22encoder_temporal_fired_0_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_ce0;

assign p_ZL22encoder_temporal_fired_0_ce1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_ce1;

assign p_ZL22encoder_temporal_fired_0_d1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_d1;

assign p_ZL22encoder_temporal_fired_0_we1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_0_we1;

assign p_ZL22encoder_temporal_fired_1_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_address0;

assign p_ZL22encoder_temporal_fired_1_address1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_address1;

assign p_ZL22encoder_temporal_fired_1_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_ce0;

assign p_ZL22encoder_temporal_fired_1_ce1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_ce1;

assign p_ZL22encoder_temporal_fired_1_d1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_d1;

assign p_ZL22encoder_temporal_fired_1_we1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_fired_1_we1;

assign p_ZL22encoder_temporal_start_0_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_address0;

assign p_ZL22encoder_temporal_start_0_address1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_address1;

assign p_ZL22encoder_temporal_start_0_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_ce0;

assign p_ZL22encoder_temporal_start_0_ce1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_ce1;

assign p_ZL22encoder_temporal_start_0_d1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_d1;

assign p_ZL22encoder_temporal_start_0_we1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_0_we1;

assign p_ZL22encoder_temporal_start_1_address0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_address0;

assign p_ZL22encoder_temporal_start_1_address1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_address1;

assign p_ZL22encoder_temporal_start_1_ce0 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_ce0;

assign p_ZL22encoder_temporal_start_1_ce1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_ce1;

assign p_ZL22encoder_temporal_start_1_d1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_d1;

assign p_ZL22encoder_temporal_start_1_we1 = grp_run_encoder_once_Pipeline_ENCODER_LOOP_fu_158_p_ZL22encoder_temporal_start_1_we1;

assign select_ln187_fu_246_p3 = ((xor_ln187_fu_240_p2[0:0] == 1'b1) ? 16'd0 : add_ln186_fu_228_p2);

assign xor_ln187_fu_240_p2 = (icmp_ln187_fu_234_p2 ^ 1'd1);

endmodule 
