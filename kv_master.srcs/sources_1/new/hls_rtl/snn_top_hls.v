





`timescale 1 ns / 1 ps 

(* CORE_GENERATION_INFO="snn_top_hls_snn_top_hls,hls_ip_2025_2,{HLS_INPUT_TYPE=cxx,HLS_INPUT_FLOAT=0,HLS_INPUT_FIXED=0,HLS_INPUT_PART=xc7z020-clg400-1,HLS_INPUT_CLOCK=10.000000,HLS_INPUT_ARCH=others,HLS_SYN_CLOCK=7.984000,HLS_SYN_LAT=295083846,HLS_SYN_TPT=none,HLS_SYN_MEM=55,HLS_SYN_DSP=0,HLS_SYN_FF=4149,HLS_SYN_LUT=9646,HLS_VERSION=2025_2}" *)

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls (
        ap_clk,
        ap_rst_n,
        s_axis_spikes_TDATA,
        s_axis_spikes_TVALID,
        s_axis_spikes_TREADY,
        s_axis_spikes_TKEEP,
        s_axis_spikes_TSTRB,
        s_axis_spikes_TUSER,
        s_axis_spikes_TLAST,
        s_axis_spikes_TID,
        s_axis_spikes_TDEST,
        s_axis_data_TDATA,
        s_axis_data_TVALID,
        s_axis_data_TREADY,
        s_axis_data_TKEEP,
        s_axis_data_TSTRB,
        s_axis_data_TUSER,
        s_axis_data_TLAST,
        s_axis_data_TID,
        s_axis_data_TDEST,
        s_axis_weights_TDATA,
        s_axis_weights_TVALID,
        s_axis_weights_TREADY,
        s_axis_weights_TKEEP,
        s_axis_weights_TSTRB,
        s_axis_weights_TUSER,
        s_axis_weights_TLAST,
        s_axis_weights_TID,
        s_axis_weights_TDEST,
        m_axis_spikes_TDATA,
        m_axis_spikes_TVALID,
        m_axis_spikes_TREADY,
        m_axis_spikes_TKEEP,
        m_axis_spikes_TSTRB,
        m_axis_spikes_TUSER,
        m_axis_spikes_TLAST,
        m_axis_spikes_TID,
        m_axis_spikes_TDEST,
        m_axis_weights_TDATA,
        m_axis_weights_TVALID,
        m_axis_weights_TREADY,
        m_axis_weights_TKEEP,
        m_axis_weights_TSTRB,
        m_axis_weights_TUSER,
        m_axis_weights_TLAST,
        m_axis_weights_TID,
        m_axis_weights_TDEST,
        spike_in_valid,
        spike_in_neuron_id,
        spike_in_weight,
        spike_in_ready,
        spike_out_valid,
        spike_out_neuron_id,
        spike_out_weight,
        spike_out_ready,
        snn_enable,
        snn_reset,
        threshold_out,
        leak_rate_out,
        snn_ready,
        snn_busy,
        s_axi_ctrl_AWVALID,
        s_axi_ctrl_AWREADY,
        s_axi_ctrl_AWADDR,
        s_axi_ctrl_WVALID,
        s_axi_ctrl_WREADY,
        s_axi_ctrl_WDATA,
        s_axi_ctrl_WSTRB,
        s_axi_ctrl_ARVALID,
        s_axi_ctrl_ARREADY,
        s_axi_ctrl_ARADDR,
        s_axi_ctrl_RVALID,
        s_axi_ctrl_RREADY,
        s_axi_ctrl_RDATA,
        s_axi_ctrl_RRESP,
        s_axi_ctrl_BVALID,
        s_axi_ctrl_BREADY,
        s_axi_ctrl_BRESP,
        interrupt
);

parameter    ap_ST_fsm_state1 = 35'd1;
parameter    ap_ST_fsm_state2 = 35'd2;
parameter    ap_ST_fsm_state3 = 35'd4;
parameter    ap_ST_fsm_state4 = 35'd8;
parameter    ap_ST_fsm_state5 = 35'd16;
parameter    ap_ST_fsm_state6 = 35'd32;
parameter    ap_ST_fsm_state7 = 35'd64;
parameter    ap_ST_fsm_state8 = 35'd128;
parameter    ap_ST_fsm_state9 = 35'd256;
parameter    ap_ST_fsm_state10 = 35'd512;
parameter    ap_ST_fsm_state11 = 35'd1024;
parameter    ap_ST_fsm_state12 = 35'd2048;
parameter    ap_ST_fsm_state13 = 35'd4096;
parameter    ap_ST_fsm_state14 = 35'd8192;
parameter    ap_ST_fsm_state15 = 35'd16384;
parameter    ap_ST_fsm_state16 = 35'd32768;
parameter    ap_ST_fsm_state17 = 35'd65536;
parameter    ap_ST_fsm_state18 = 35'd131072;
parameter    ap_ST_fsm_state19 = 35'd262144;
parameter    ap_ST_fsm_state20 = 35'd524288;
parameter    ap_ST_fsm_state21 = 35'd1048576;
parameter    ap_ST_fsm_state22 = 35'd2097152;
parameter    ap_ST_fsm_state23 = 35'd4194304;
parameter    ap_ST_fsm_state24 = 35'd8388608;
parameter    ap_ST_fsm_state25 = 35'd16777216;
parameter    ap_ST_fsm_state26 = 35'd33554432;
parameter    ap_ST_fsm_state27 = 35'd67108864;
parameter    ap_ST_fsm_state28 = 35'd134217728;
parameter    ap_ST_fsm_state29 = 35'd268435456;
parameter    ap_ST_fsm_state30 = 35'd536870912;
parameter    ap_ST_fsm_state31 = 35'd1073741824;
parameter    ap_ST_fsm_state32 = 35'd2147483648;
parameter    ap_ST_fsm_state33 = 35'd4294967296;
parameter    ap_ST_fsm_state34 = 35'd8589934592;
parameter    ap_ST_fsm_state35 = 35'd17179869184;
parameter    C_S_AXI_CTRL_DATA_WIDTH = 32;
parameter    C_S_AXI_CTRL_ADDR_WIDTH = 8;
parameter    C_S_AXI_DATA_WIDTH = 32;

parameter C_S_AXI_CTRL_WSTRB_WIDTH = (32 / 8);
parameter C_S_AXI_WSTRB_WIDTH = (32 / 8);

input   ap_clk;
input   ap_rst_n;
input  [31:0] s_axis_spikes_TDATA;
input   s_axis_spikes_TVALID;
output   s_axis_spikes_TREADY;
input  [3:0] s_axis_spikes_TKEEP;
input  [3:0] s_axis_spikes_TSTRB;
input  [0:0] s_axis_spikes_TUSER;
input  [0:0] s_axis_spikes_TLAST;
input  [0:0] s_axis_spikes_TID;
input  [0:0] s_axis_spikes_TDEST;
input  [31:0] s_axis_data_TDATA;
input   s_axis_data_TVALID;
output   s_axis_data_TREADY;
input  [3:0] s_axis_data_TKEEP;
input  [3:0] s_axis_data_TSTRB;
input  [0:0] s_axis_data_TUSER;
input  [0:0] s_axis_data_TLAST;
input  [0:0] s_axis_data_TID;
input  [0:0] s_axis_data_TDEST;
input  [31:0] s_axis_weights_TDATA;
input   s_axis_weights_TVALID;
output   s_axis_weights_TREADY;
input  [3:0] s_axis_weights_TKEEP;
input  [3:0] s_axis_weights_TSTRB;
input  [0:0] s_axis_weights_TUSER;
input  [0:0] s_axis_weights_TLAST;
input  [0:0] s_axis_weights_TID;
input  [0:0] s_axis_weights_TDEST;
output  [31:0] m_axis_spikes_TDATA;
output   m_axis_spikes_TVALID;
input   m_axis_spikes_TREADY;
output  [3:0] m_axis_spikes_TKEEP;
output  [3:0] m_axis_spikes_TSTRB;
output  [0:0] m_axis_spikes_TUSER;
output  [0:0] m_axis_spikes_TLAST;
output  [0:0] m_axis_spikes_TID;
output  [0:0] m_axis_spikes_TDEST;
output  [31:0] m_axis_weights_TDATA;
output   m_axis_weights_TVALID;
input   m_axis_weights_TREADY;
output  [3:0] m_axis_weights_TKEEP;
output  [3:0] m_axis_weights_TSTRB;
output  [0:0] m_axis_weights_TUSER;
output  [0:0] m_axis_weights_TLAST;
output  [0:0] m_axis_weights_TID;
output  [0:0] m_axis_weights_TDEST;
output  [0:0] spike_in_valid;
output  [7:0] spike_in_neuron_id;
output  [7:0] spike_in_weight;
input  [0:0] spike_in_ready;
input  [0:0] spike_out_valid;
input  [7:0] spike_out_neuron_id;
input  [7:0] spike_out_weight;
output  [0:0] spike_out_ready;
output  [0:0] snn_enable;
output  [0:0] snn_reset;
output  [15:0] threshold_out;
output  [15:0] leak_rate_out;
input  [0:0] snn_ready;
input  [0:0] snn_busy;
input   s_axi_ctrl_AWVALID;
output   s_axi_ctrl_AWREADY;
input  [C_S_AXI_CTRL_ADDR_WIDTH - 1:0] s_axi_ctrl_AWADDR;
input   s_axi_ctrl_WVALID;
output   s_axi_ctrl_WREADY;
input  [C_S_AXI_CTRL_DATA_WIDTH - 1:0] s_axi_ctrl_WDATA;
input  [C_S_AXI_CTRL_WSTRB_WIDTH - 1:0] s_axi_ctrl_WSTRB;
input   s_axi_ctrl_ARVALID;
output   s_axi_ctrl_ARREADY;
input  [C_S_AXI_CTRL_ADDR_WIDTH - 1:0] s_axi_ctrl_ARADDR;
output   s_axi_ctrl_RVALID;
input   s_axi_ctrl_RREADY;
output  [C_S_AXI_CTRL_DATA_WIDTH - 1:0] s_axi_ctrl_RDATA;
output  [1:0] s_axi_ctrl_RRESP;
output   s_axi_ctrl_BVALID;
input   s_axi_ctrl_BREADY;
output  [1:0] s_axi_ctrl_BRESP;
output   interrupt;

reg[0:0] spike_in_valid;
reg[7:0] spike_in_neuron_id;
reg[7:0] spike_in_weight;
reg[0:0] spike_out_ready;
reg[0:0] snn_enable;
reg[0:0] snn_reset;
reg[15:0] threshold_out;
reg[15:0] leak_rate_out;

 reg    ap_rst_n_inv;
wire    ap_start;
reg    ap_done;
reg    ap_idle;
(* fsm_encoding = "none" *) reg   [34:0] ap_CS_fsm;
wire    ap_CS_fsm_state1;
reg    ap_ready;
wire   [31:0] ctrl_reg;
wire   [31:0] config_reg;
wire   [31:0] mode_reg;
wire   [31:0] time_steps_reg;
wire   [143:0] learning_params;
wire   [143:0] encoder_config;
wire   [31:0] status_reg;
reg    status_reg_ap_vld;
reg    spike_count_reg_ap_vld;
wire   [31:0] weight_sum_reg;
reg    weight_sum_reg_ap_vld;
reg    version_reg_ap_vld;
wire   [7:0] reward_signal;
reg   [0:0] initialized;
reg   [1:0] last_mode;
reg   [31:0] timestamp;
reg   [31:0] spike_counter;
reg   [31:0] encoder_spike_counter;
reg   [7:0] checkpoint_col;
reg   [0:0] encoder_frame_loaded;
reg    p_ZL22encoder_temporal_fired_0_ce0;
wire   [0:0] p_ZL22encoder_temporal_fired_0_q0;
reg   [8:0] p_ZL22encoder_temporal_fired_0_address1;
reg    p_ZL22encoder_temporal_fired_0_ce1;
reg    p_ZL22encoder_temporal_fired_0_we1;
reg   [0:0] p_ZL22encoder_temporal_fired_0_d1;
wire   [0:0] p_ZL22encoder_temporal_fired_0_q1;
reg    p_ZL22encoder_temporal_start_0_ce0;
wire   [31:0] p_ZL22encoder_temporal_start_0_q0;
reg   [8:0] p_ZL22encoder_temporal_start_0_address1;
reg    p_ZL22encoder_temporal_start_0_ce1;
reg    p_ZL22encoder_temporal_start_0_we1;
reg   [31:0] p_ZL22encoder_temporal_start_0_d1;
reg    p_ZL22encoder_temporal_fired_1_ce0;
wire   [0:0] p_ZL22encoder_temporal_fired_1_q0;
reg   [8:0] p_ZL22encoder_temporal_fired_1_address1;
reg    p_ZL22encoder_temporal_fired_1_ce1;
reg    p_ZL22encoder_temporal_fired_1_we1;
reg   [0:0] p_ZL22encoder_temporal_fired_1_d1;
wire   [0:0] p_ZL22encoder_temporal_fired_1_q1;
reg    p_ZL22encoder_temporal_start_1_ce0;
wire   [31:0] p_ZL22encoder_temporal_start_1_q0;
reg   [8:0] p_ZL22encoder_temporal_start_1_address1;
reg    p_ZL22encoder_temporal_start_1_ce1;
reg    p_ZL22encoder_temporal_start_1_we1;
reg   [31:0] p_ZL22encoder_temporal_start_1_d1;
reg   [6:0] p_ZL15pre_eligibility_0_address0;
reg    p_ZL15pre_eligibility_0_ce0;
wire   [7:0] p_ZL15pre_eligibility_0_q0;
reg   [6:0] p_ZL15pre_eligibility_0_address1;
reg    p_ZL15pre_eligibility_0_ce1;
reg    p_ZL15pre_eligibility_0_we1;
reg   [7:0] p_ZL15pre_eligibility_0_d1;
reg   [6:0] p_ZL16post_eligibility_0_address0;
reg    p_ZL16post_eligibility_0_ce0;
wire   [7:0] p_ZL16post_eligibility_0_q0;
reg   [6:0] p_ZL16post_eligibility_0_address1;
reg    p_ZL16post_eligibility_0_ce1;
reg    p_ZL16post_eligibility_0_we1;
reg   [7:0] p_ZL16post_eligibility_0_d1;
reg   [6:0] p_ZL15pre_eligibility_1_address0;
reg    p_ZL15pre_eligibility_1_ce0;
wire   [7:0] p_ZL15pre_eligibility_1_q0;
reg   [6:0] p_ZL15pre_eligibility_1_address1;
reg    p_ZL15pre_eligibility_1_ce1;
reg    p_ZL15pre_eligibility_1_we1;
reg   [7:0] p_ZL15pre_eligibility_1_d1;
reg   [6:0] p_ZL16post_eligibility_1_address0;
reg    p_ZL16post_eligibility_1_ce0;
wire   [7:0] p_ZL16post_eligibility_1_q0;
reg   [6:0] p_ZL16post_eligibility_1_address1;
reg    p_ZL16post_eligibility_1_ce1;
reg    p_ZL16post_eligibility_1_we1;
reg   [7:0] p_ZL16post_eligibility_1_d1;
reg   [6:0] pre_traces_trace_0_address0;
reg    pre_traces_trace_0_ce0;
wire   [7:0] pre_traces_trace_0_q0;
reg   [6:0] pre_traces_trace_0_address1;
reg    pre_traces_trace_0_ce1;
reg    pre_traces_trace_0_we1;
reg   [7:0] pre_traces_trace_0_d1;
reg   [6:0] pre_traces_last_spike_time_0_address0;
reg    pre_traces_last_spike_time_0_ce0;
wire   [15:0] pre_traces_last_spike_time_0_q0;
reg   [6:0] pre_traces_last_spike_time_0_address1;
reg    pre_traces_last_spike_time_0_ce1;
reg    pre_traces_last_spike_time_0_we1;
reg   [15:0] pre_traces_last_spike_time_0_d1;
reg   [6:0] post_traces_trace_0_address0;
reg    post_traces_trace_0_ce0;
wire   [7:0] post_traces_trace_0_q0;
reg   [6:0] post_traces_trace_0_address1;
reg    post_traces_trace_0_ce1;
reg    post_traces_trace_0_we1;
reg   [7:0] post_traces_trace_0_d1;
reg   [6:0] post_traces_last_spike_time_0_address0;
reg    post_traces_last_spike_time_0_ce0;
wire   [15:0] post_traces_last_spike_time_0_q0;
reg   [6:0] post_traces_last_spike_time_0_address1;
reg    post_traces_last_spike_time_0_ce1;
reg    post_traces_last_spike_time_0_we1;
reg   [15:0] post_traces_last_spike_time_0_d1;
reg   [6:0] pre_traces_trace_1_address0;
reg    pre_traces_trace_1_ce0;
wire   [7:0] pre_traces_trace_1_q0;
reg   [6:0] pre_traces_trace_1_address1;
reg    pre_traces_trace_1_ce1;
reg    pre_traces_trace_1_we1;
reg   [7:0] pre_traces_trace_1_d1;
reg   [6:0] pre_traces_last_spike_time_1_address0;
reg    pre_traces_last_spike_time_1_ce0;
wire   [15:0] pre_traces_last_spike_time_1_q0;
reg   [6:0] pre_traces_last_spike_time_1_address1;
reg    pre_traces_last_spike_time_1_ce1;
reg    pre_traces_last_spike_time_1_we1;
reg   [15:0] pre_traces_last_spike_time_1_d1;
reg   [6:0] post_traces_trace_1_address0;
reg    post_traces_trace_1_ce0;
wire   [7:0] post_traces_trace_1_q0;
reg   [6:0] post_traces_trace_1_address1;
reg    post_traces_trace_1_ce1;
reg    post_traces_trace_1_we1;
reg   [7:0] post_traces_trace_1_d1;
reg   [6:0] post_traces_last_spike_time_1_address0;
reg    post_traces_last_spike_time_1_ce0;
wire   [15:0] post_traces_last_spike_time_1_q0;
reg   [6:0] post_traces_last_spike_time_1_address1;
reg    post_traces_last_spike_time_1_ce1;
reg    post_traces_last_spike_time_1_we1;
reg   [15:0] post_traces_last_spike_time_1_d1;
reg    p_ZL17encoder_phase_acc_0_ce0;
wire   [15:0] p_ZL17encoder_phase_acc_0_q0;
reg   [8:0] p_ZL17encoder_phase_acc_0_address1;
reg    p_ZL17encoder_phase_acc_0_ce1;
reg    p_ZL17encoder_phase_acc_0_we1;
reg   [15:0] p_ZL17encoder_phase_acc_0_d1;
reg    p_ZL17encoder_phase_acc_1_ce0;
wire   [15:0] p_ZL17encoder_phase_acc_1_q0;
reg   [8:0] p_ZL17encoder_phase_acc_1_address1;
reg    p_ZL17encoder_phase_acc_1_ce1;
reg    p_ZL17encoder_phase_acc_1_we1;
reg   [15:0] p_ZL17encoder_phase_acc_1_d1;
reg   [15:0] latency_window_counter;
reg   [14:0] p_ZL13weight_memory_0_address0;
reg    p_ZL13weight_memory_0_ce0;
wire   [7:0] p_ZL13weight_memory_0_q0;
reg   [14:0] p_ZL13weight_memory_0_address1;
reg    p_ZL13weight_memory_0_ce1;
reg    p_ZL13weight_memory_0_we1;
reg   [7:0] p_ZL13weight_memory_0_d1;
wire   [7:0] p_ZL13weight_memory_0_q1;
reg   [14:0] p_ZL13weight_memory_1_address0;
reg    p_ZL13weight_memory_1_ce0;
wire   [7:0] p_ZL13weight_memory_1_q0;
reg   [14:0] p_ZL13weight_memory_1_address1;
reg    p_ZL13weight_memory_1_ce1;
reg    p_ZL13weight_memory_1_we1;
reg   [7:0] p_ZL13weight_memory_1_d1;
wire   [7:0] p_ZL13weight_memory_1_q1;
reg   [8:0] p_ZL13encoder_frame_0_address0;
reg    p_ZL13encoder_frame_0_ce0;
reg    p_ZL13encoder_frame_0_we0;
wire   [7:0] p_ZL13encoder_frame_0_q0;
reg    p_ZL13encoder_frame_0_ce1;
reg    p_ZL13encoder_frame_0_we1;
reg   [8:0] p_ZL13encoder_frame_1_address0;
reg    p_ZL13encoder_frame_1_ce0;
reg    p_ZL13encoder_frame_1_we0;
wire   [7:0] p_ZL13encoder_frame_1_q0;
reg    p_ZL13encoder_frame_1_ce1;
reg    p_ZL13encoder_frame_1_we1;
reg   [3:0] EXP_DECAY_LUT_address0;
reg    EXP_DECAY_LUT_ce0;
wire   [7:0] EXP_DECAY_LUT_q0;
reg    s_axis_spikes_TDATA_blk_n;
wire    ap_CS_fsm_state10;
wire   [0:0] tmp_s_nbreadreq_fu_652_p3;
wire   [0:0] tmp_1_nbreadreq_fu_659_p9;
reg   [0:0] encoder_enable_reg_2135;
reg    s_axis_weights_TDATA_blk_n;
wire    ap_CS_fsm_state3;
reg   [0:0] weight_load_mode_reg_2124;
wire   [0:0] tmp_nbreadreq_fu_538_p9;
reg    m_axis_spikes_TDATA_blk_n;
wire    ap_CS_fsm_state13;
reg   [0:0] spike_out_valid_read_reg_2020;
wire   [0:0] grp_nbwritereq_fu_702_p9;
wire    ap_CS_fsm_state14;
reg    m_axis_weights_TDATA_blk_n;
wire    ap_CS_fsm_state21;
wire    ap_CS_fsm_state22;
reg   [0:0] or_ln895_reg_2284;
reg   [0:0] tmp_6_reg_2395;
reg   [31:0] reg_1248;
wire    ap_CS_fsm_state5;
wire    ap_CS_fsm_state8;
reg   [0:0] snn_busy_read_reg_1997;
reg   [0:0] snn_ready_read_reg_2002;
reg   [7:0] spike_out_weight_read_reg_2007;
reg   [7:0] spike_out_neuron_id_read_reg_2012;
reg   [0:0] spike_in_ready_read_reg_2024;
reg   [7:0] reward_signal_read_reg_2029;
reg   [0:0] learning_params_rstdp_enable_reg_2047;
wire   [3:0] encoder_config_encoding_type_fu_1262_p1;
reg   [3:0] encoder_config_encoding_type_reg_2054;
reg   [0:0] encoder_config_two_neuron_enable_reg_2059;
reg   [7:0] encoder_config_baseline_reg_2064;
reg   [15:0] encoder_config_rate_scale_reg_2069;
reg   [15:0] encoder_config_latency_window_reg_2074;
reg   [15:0] encoder_config_delta_threshold_reg_2079;
reg   [15:0] encoder_config_delta_decay_reg_2084;
reg   [15:0] encoder_config_num_channels_reg_2089;
reg   [7:0] encoder_config_default_weight_reg_2094;
wire   [0:0] enable_fu_1330_p1;
reg   [0:0] enable_reg_2099;
wire   [0:0] reset_fu_1334_p3;
reg   [0:0] reset_reg_2105;
reg   [0:0] clear_counters_reg_2110;
reg   [0:0] weight_read_mode_reg_2114;
reg   [0:0] apply_reward_reg_2119;
wire   [1:0] op_mode_fu_1382_p1;
reg   [1:0] op_mode_reg_2128;
wire   [0:0] checkpoint_mode_fu_1394_p2;
reg   [0:0] checkpoint_mode_reg_2140;
wire   [0:0] stdp_active_fu_1406_p2;
reg   [0:0] stdp_active_reg_2146;
wire   [15:0] time_steps_1_fu_1422_p3;
reg   [15:0] time_steps_1_reg_2152;
wire   [15:0] threshold_fu_1430_p1;
reg   [15:0] threshold_reg_2158;
reg   [15:0] leak_rate_reg_2163;
reg   [0:0] initialized_load_reg_2168;
wire   [0:0] or_ln711_fu_1456_p2;
reg   [0:0] or_ln711_reg_2175;
reg   [0:0] tmp_reg_2179;
reg   [7:0] weight_val_reg_2183;
reg   [0:0] tmp_17_reg_2189;
reg   [14:0] p_ZL13weight_memory_0_addr_1_reg_2193;
reg   [14:0] p_ZL13weight_memory_1_addr_1_reg_2198;
wire   [0:0] grp_load_fu_1230_p1;
reg   [0:0] encoder_frame_loaded_load_reg_2203;
wire    ap_CS_fsm_state4;
wire   [0:0] tmp_4_nbreadreq_fu_604_p9;
reg   [0:0] tmp_4_reg_2207;
wire   [9:0] zext_ln866_fu_1586_p1;
reg   [9:0] zext_ln866_reg_2253;
wire    ap_CS_fsm_state7;
wire   [0:0] trunc_ln548_fu_1589_p1;
reg   [0:0] trunc_ln548_reg_2258;
reg   [6:0] p_ZL16post_eligibility_0_addr_reg_2263;
reg   [6:0] p_ZL16post_eligibility_1_addr_reg_2269;
wire   [0:0] and_ln826_fu_1607_p2;
reg   [0:0] and_ln826_reg_2275;
wire   [0:0] xor_ln889_fu_1615_p2;
reg   [0:0] xor_ln889_reg_2279;
wire   [0:0] or_ln895_fu_1621_p2;
wire   [0:0] or_ln889_fu_1630_p2;
reg   [0:0] or_ln889_reg_2288;
wire   [15:0] t_2_fu_1653_p2;
reg   [15:0] t_2_reg_2295;
reg   [0:0] encoder_frame_loaded_load_1_reg_2300;
reg   [0:0] tmp_s_reg_2310;
reg   [0:0] tmp_1_reg_2314;
wire   [17:0] trunc_ln827_fu_1695_p1;
wire   [17:0] enc_word_data_fu_1699_p1;
wire   [7:0] trunc_ln846_fu_1703_p1;
reg   [7:0] trunc_ln846_reg_2328;
wire    ap_CS_fsm_state11;
reg   [7:0] weight_reg_2334;
wire   [15:0] trunc_ln854_fu_1718_p1;
reg   [15:0] trunc_ln854_reg_2339;
wire   [0:0] trunc_ln541_fu_1723_p1;
reg   [0:0] trunc_ln541_reg_2344;
reg   [6:0] p_ZL15pre_eligibility_0_addr_reg_2349;
reg   [6:0] p_ZL15pre_eligibility_1_addr_reg_2355;
reg   [1:0] tmp_18_reg_2361;
wire    ap_CS_fsm_state12;
wire   [7:0] trunc_ln542_fu_1770_p1;
reg   [7:0] trunc_ln542_reg_2366;
reg   [0:0] tmp_2_reg_2371;
wire   [15:0] trunc_ln883_fu_1823_p1;
reg   [15:0] trunc_ln883_reg_2380;
reg   [1:0] tmp_19_reg_2385;
wire    ap_CS_fsm_state15;
wire   [7:0] trunc_ln549_fu_1855_p1;
reg   [7:0] trunc_ln549_reg_2390;
wire   [0:0] tmp_6_nbwritereq_fu_753_p9;
wire    ap_CS_fsm_state20;
reg   [7:0] checkpoint_col_load_reg_2399;
wire   [0:0] trunc_ln900_fu_1892_p1;
reg   [0:0] trunc_ln900_reg_2404;
wire    grp_encoder_reset_temporal_state_fu_1012_ap_start;
wire    grp_encoder_reset_temporal_state_fu_1012_ap_done;
wire    grp_encoder_reset_temporal_state_fu_1012_ap_idle;
wire    grp_encoder_reset_temporal_state_fu_1012_ap_ready;
reg   [31:0] grp_encoder_reset_temporal_state_fu_1012_now_val;
wire   [8:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_address1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_ce1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_we1;
wire   [0:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_d1;
wire   [8:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_address1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_ce1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_we1;
wire   [31:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_d1;
wire   [8:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_address1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_ce1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_we1;
wire   [0:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_d1;
wire   [8:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_address1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_ce1;
wire    grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_we1;
wire   [31:0] grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_d1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_done;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_idle;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_ready;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_d1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_done;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_idle;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_ready;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_we1;
wire   [15:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_we1;
wire   [15:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_we1;
wire   [15:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_d1;
wire   [6:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_we1;
wire   [15:0] grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_d1;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_done;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_idle;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_ready;
wire   [8:0] grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_address1;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_we1;
wire   [15:0] grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_d1;
wire   [8:0] grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_address1;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_ce1;
wire    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_we1;
wire   [15:0] grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_d1;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_done;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_idle;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_ready;
wire   [14:0] grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_address1;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_ce1;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_d1;
wire   [14:0] grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_address1;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_ce1;
wire    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_d1;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_done;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_idle;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_ready;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_s_axis_data_TREADY;
wire   [8:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_address0;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_ce0;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_we0;
wire   [7:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_d0;
wire   [8:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_address1;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_ce1;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_d1;
wire   [8:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_address0;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_ce0;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_we0;
wire   [7:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_d0;
wire   [8:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_address1;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_ce1;
wire    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_we1;
wire   [7:0] grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_d1;
wire    grp_run_encoder_once_fu_1096_ap_start;
wire    grp_run_encoder_once_fu_1096_ap_done;
wire    grp_run_encoder_once_fu_1096_ap_idle;
wire    grp_run_encoder_once_fu_1096_ap_ready;
wire   [40:0] grp_run_encoder_once_fu_1096_encoder_spikes_din;
wire    grp_run_encoder_once_fu_1096_encoder_spikes_write;
wire   [15:0] grp_run_encoder_once_fu_1096_latency_window_counter_o;
wire    grp_run_encoder_once_fu_1096_latency_window_counter_o_ap_vld;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_0_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_0_ce0;
wire   [31:0] grp_run_encoder_once_fu_1096_encoder_spike_counter_o;
wire    grp_run_encoder_once_fu_1096_encoder_spike_counter_o_ap_vld;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_ce0;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_address1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_ce1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_we1;
wire   [0:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_d1;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_ce0;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_address1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_ce1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_we1;
wire   [0:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_d1;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_ce0;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_address1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_ce1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_we1;
wire   [31:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_d1;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_ce0;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_address1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_ce1;
wire    grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_we1;
wire   [31:0] grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_d1;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_ce0;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_address1;
wire    grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_ce1;
wire    grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_we1;
wire   [15:0] grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_d1;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_ce0;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_address1;
wire    grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_ce1;
wire    grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_we1;
wire   [15:0] grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_d1;
wire   [8:0] grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_1_address0;
wire    grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_1_ce0;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_done;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_idle;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_ready;
wire   [13:0] grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_weight_sum_out;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_weight_sum_out_ap_vld;
wire   [14:0] grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_address0;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_ce0;
wire   [14:0] grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_address1;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_ce1;
wire   [14:0] grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_address0;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_ce0;
wire   [14:0] grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_address1;
wire    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_ce1;
wire    grp_process_pre_spike_aer_fu_1144_ap_start;
wire    grp_process_pre_spike_aer_fu_1144_ap_done;
wire    grp_process_pre_spike_aer_fu_1144_ap_idle;
wire    grp_process_pre_spike_aer_fu_1144_ap_ready;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_address0;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_address1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_ce1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_we1;
wire   [7:0] grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_d1;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_address0;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_address1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_ce1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_we1;
wire   [7:0] grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_d1;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_address0;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_address1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_ce1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_we1;
wire   [15:0] grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_d1;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_address0;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_address1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_ce1;
wire    grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_we1;
wire   [15:0] grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_d1;
wire   [3:0] grp_process_pre_spike_aer_fu_1144_EXP_DECAY_LUT_address0;
wire    grp_process_pre_spike_aer_fu_1144_EXP_DECAY_LUT_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_post_traces_trace_1_address0;
wire    grp_process_pre_spike_aer_fu_1144_post_traces_trace_1_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_1_address0;
wire    grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_1_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_post_traces_trace_0_address0;
wire    grp_process_pre_spike_aer_fu_1144_post_traces_trace_0_ce0;
wire   [6:0] grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_0_address0;
wire    grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_0_ce0;
wire   [14:0] grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_address0;
wire    grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_ce0;
wire   [14:0] grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_address1;
wire    grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_ce1;
wire    grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_we1;
wire   [7:0] grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_d1;
wire   [14:0] grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_address0;
wire    grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_ce0;
wire   [14:0] grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_address1;
wire    grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_ce1;
wire    grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_we1;
wire   [7:0] grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_d1;
wire    grp_process_post_spike_aer_fu_1172_ap_start;
wire    grp_process_post_spike_aer_fu_1172_ap_done;
wire    grp_process_post_spike_aer_fu_1172_ap_idle;
wire    grp_process_post_spike_aer_fu_1172_ap_ready;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_trace_0_address0;
wire    grp_process_post_spike_aer_fu_1172_post_traces_trace_0_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_trace_0_address1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_trace_0_ce1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_trace_0_we1;
wire   [7:0] grp_process_post_spike_aer_fu_1172_post_traces_trace_0_d1;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_trace_1_address0;
wire    grp_process_post_spike_aer_fu_1172_post_traces_trace_1_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_trace_1_address1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_trace_1_ce1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_trace_1_we1;
wire   [7:0] grp_process_post_spike_aer_fu_1172_post_traces_trace_1_d1;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_address0;
wire    grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_address1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_ce1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_we1;
wire   [15:0] grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_d1;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_address0;
wire    grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_address1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_ce1;
wire    grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_we1;
wire   [15:0] grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_d1;
wire   [3:0] grp_process_post_spike_aer_fu_1172_EXP_DECAY_LUT_address0;
wire    grp_process_post_spike_aer_fu_1172_EXP_DECAY_LUT_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_pre_traces_trace_1_address0;
wire    grp_process_post_spike_aer_fu_1172_pre_traces_trace_1_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_1_address0;
wire    grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_1_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_pre_traces_trace_0_address0;
wire    grp_process_post_spike_aer_fu_1172_pre_traces_trace_0_ce0;
wire   [6:0] grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_0_address0;
wire    grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_0_ce0;
wire   [14:0] grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_address0;
wire    grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_ce0;
wire   [14:0] grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_address1;
wire    grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_ce1;
wire    grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_we1;
wire   [7:0] grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_d1;
wire   [14:0] grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_address0;
wire    grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_ce0;
wire   [14:0] grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_address1;
wire    grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_ce1;
wire    grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_we1;
wire   [7:0] grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_d1;
wire    grp_apply_rstdp_reward_fu_1200_ap_start;
wire    grp_apply_rstdp_reward_fu_1200_ap_done;
wire    grp_apply_rstdp_reward_fu_1200_ap_idle;
wire    grp_apply_rstdp_reward_fu_1200_ap_ready;
wire   [6:0] grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_0_address0;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_0_ce0;
wire   [6:0] grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_1_address0;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_1_ce0;
wire   [6:0] grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_0_address0;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_0_ce0;
wire   [6:0] grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_1_address0;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_1_ce0;
wire   [14:0] grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_address0;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_ce0;
wire   [14:0] grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_address1;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_ce1;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_we1;
wire   [7:0] grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_d1;
wire   [14:0] grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_address0;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_ce0;
wire   [14:0] grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_address1;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_ce1;
wire    grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_we1;
wire   [7:0] grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_d1;
wire    grp_decay_eligibility_traces_fu_1218_ap_start;
wire    grp_decay_eligibility_traces_fu_1218_ap_done;
wire    grp_decay_eligibility_traces_fu_1218_ap_idle;
wire    grp_decay_eligibility_traces_fu_1218_ap_ready;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_address0;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_ce0;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_address1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_ce1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_we1;
wire   [7:0] grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_d1;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_address0;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_ce0;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_address1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_ce1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_we1;
wire   [7:0] grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_d1;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_address0;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_ce0;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_address1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_ce1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_we1;
wire   [7:0] grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_d1;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_address0;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_ce0;
wire   [6:0] grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_address1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_ce1;
wire    grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_we1;
wire   [7:0] grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_d1;
reg   [1:0] last_mode_loc_0_reg_947;
reg    ap_predicate_op237_read_state3;
reg    ap_block_state3;
reg    ap_predicate_op229_call_state3;
reg    ap_block_state3_on_subcall_done;
reg   [17:0] in_pkt_data_2_reg_958;
reg    ap_predicate_op335_read_state10;
wire   [40:0] encoder_spikes_dout;
wire    encoder_spikes_empty_n;
reg    encoder_spikes_read;
reg    ap_predicate_op339_read_state10;
reg    ap_block_state10;
reg   [7:0] empty_61_reg_967;
reg    ap_predicate_op388_write_state13;
reg    ap_block_state13;
wire    ap_CS_fsm_state9;
reg    ap_predicate_op327_call_state9;
reg    ap_block_state9_on_subcall_done;
reg   [7:0] empty_62_reg_982;
reg   [0:0] ap_phi_mux_empty_63_phi_fu_1001_p6;
reg   [0:0] empty_63_reg_997;
reg    grp_encoder_reset_temporal_state_fu_1012_ap_start_reg;
wire    ap_CS_fsm_state2;
wire    ap_CS_fsm_state6;
reg    grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start_reg;
wire    p_ZL15pre_eligibility_0_we1_out;
wire    p_ZL16post_eligibility_0_we1_out;
wire    p_ZL15pre_eligibility_1_we1_out;
wire    p_ZL16post_eligibility_1_we1_out;
reg    grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start_reg;
reg    grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start_reg;
reg    grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start_reg;
reg    ap_block_state2_on_subcall_done;
wire    p_ZL13weight_memory_0_we1_out;
wire    p_ZL13weight_memory_1_we1_out;
reg    grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start_reg;
reg    grp_run_encoder_once_fu_1096_ap_start_reg;
wire   [0:0] icmp_ln814_fu_1648_p2;
wire    encoder_spikes_full_n;
reg    encoder_spikes_write;
reg    grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start_reg;
wire    ap_CS_fsm_state23;
reg    grp_process_pre_spike_aer_fu_1144_ap_start_reg;
reg    grp_process_post_spike_aer_fu_1172_ap_start_reg;
reg    grp_apply_rstdp_reward_fu_1200_ap_start_reg;
wire    ap_CS_fsm_state17;
wire    ap_CS_fsm_state18;
reg    grp_decay_eligibility_traces_fu_1218_ap_start_reg;
wire    ap_CS_fsm_state19;
wire   [63:0] zext_ln767_fu_1546_p1;
wire   [63:0] zext_ln548_fu_1601_p1;
wire   [63:0] zext_ln541_fu_1737_p1;
wire   [63:0] zext_ln900_fu_1906_p1;
wire   [31:0] add_ln920_fu_1945_p2;
reg    ap_predicate_op442_write_state22;
reg    ap_block_state22;
wire   [31:0] add_ln858_fu_1788_p2;
wire    ap_CS_fsm_state24;
wire   [7:0] add_ln909_fu_1912_p2;
reg    ap_block_state20_on_subcall_done;
wire   [0:0] and_ln803_fu_1575_p2;
reg   [0:0] p_phi17_fu_436;
wire   [0:0] icmp_ln814_1_fu_1659_p2;
reg   [0:0] p_phi16_fu_440;
reg   [7:0] p_phi15_fu_444;
reg   [7:0] p_phi_fu_448;
reg   [15:0] t_fu_452;
reg   [0:0] empty_59_fu_456;
wire   [0:0] and_ln889_1_fu_1873_p2;
wire    ap_CS_fsm_state16;
reg   [0:0] snn_enable_preg;
reg   [0:0] snn_reset_preg;
reg   [15:0] threshold_out_preg;
reg   [15:0] leak_rate_out_preg;
reg   [0:0] spike_in_valid_preg;
reg   [7:0] spike_in_neuron_id_preg;
reg   [7:0] spike_in_weight_preg;
reg   [0:0] spike_out_ready_preg;
reg    p_ZL13weight_memory_0_we1_local;
reg    p_ZL13weight_memory_0_ce1_local;
reg    p_ZL13weight_memory_0_ce0_local;
reg    p_ZL13weight_memory_1_we1_local;
reg    p_ZL13weight_memory_1_ce1_local;
reg    p_ZL13weight_memory_1_ce0_local;
reg    p_ZL15pre_eligibility_0_ce0_local;
reg    p_ZL15pre_eligibility_0_we1_local;
wire   [7:0] select_ln542_fu_1779_p3;
reg    p_ZL15pre_eligibility_0_ce1_local;
reg    p_ZL15pre_eligibility_1_ce0_local;
reg    p_ZL15pre_eligibility_1_we1_local;
reg    p_ZL15pre_eligibility_1_ce1_local;
reg    p_ZL16post_eligibility_0_ce0_local;
reg    p_ZL16post_eligibility_0_we1_local;
wire   [7:0] select_ln549_fu_1864_p3;
reg    p_ZL16post_eligibility_0_ce1_local;
reg    p_ZL16post_eligibility_1_ce0_local;
reg    p_ZL16post_eligibility_1_we1_local;
reg    p_ZL16post_eligibility_1_ce1_local;
wire   [0:0] learning_enable_fu_1350_p3;
wire   [0:0] stdp_mode_fu_1400_p2;
wire   [0:0] icmp_ln703_fu_1412_p2;
wire   [15:0] time_steps_fu_1418_p1;
wire   [0:0] xor_ln711_fu_1450_p2;
wire   [7:0] trunc_ln767_fu_1534_p1;
wire   [6:0] lshr_ln4_fu_1524_p4;
wire   [14:0] tmp_5_fu_1538_p3;
wire   [0:0] icmp_ln803_fu_1570_p2;
wire   [6:0] lshr_ln5_fu_1592_p4;
wire   [0:0] and_ln889_fu_1611_p2;
wire   [0:0] xor_ln889_1_fu_1625_p2;
wire   [6:0] lshr_ln6_fu_1727_p4;
wire   [7:0] select_ln541_fu_1743_p3;
wire  signed [8:0] sext_ln541_fu_1750_p1;
wire   [8:0] new_elig_fu_1754_p2;
wire   [0:0] icmp_ln542_fu_1774_p2;
wire   [13:0] trunc_ln873_fu_1810_p1;
wire   [7:0] select_ln548_fu_1828_p3;
wire  signed [8:0] sext_ln548_fu_1835_p1;
wire   [8:0] new_elig_1_fu_1839_p2;
wire   [0:0] icmp_ln549_fu_1859_p2;
wire   [6:0] lshr_ln7_fu_1896_p4;
wire   [7:0] select_ln900_fu_1924_p3;
wire   [23:0] tmp_7_fu_1931_p4;
wire   [7:0] status_fu_1971_p8;
wire    ap_CS_fsm_state35;
wire    regslice_both_m_axis_spikes_V_data_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_data_V_U_apdone_blk;
reg    ap_block_state35;
reg   [34:0] ap_NS_fsm;
reg    ap_ST_fsm_state1_blk;
reg    ap_ST_fsm_state2_blk;
reg    ap_ST_fsm_state3_blk;
wire    ap_ST_fsm_state4_blk;
wire    ap_ST_fsm_state5_blk;
reg    ap_block_state6_on_subcall_done;
reg    ap_ST_fsm_state6_blk;
wire    ap_ST_fsm_state7_blk;
wire    ap_ST_fsm_state8_blk;
reg    ap_ST_fsm_state9_blk;
reg    ap_ST_fsm_state10_blk;
wire    ap_ST_fsm_state11_blk;
reg    ap_ST_fsm_state12_blk;
reg    ap_ST_fsm_state13_blk;
reg    ap_ST_fsm_state14_blk;
reg    ap_ST_fsm_state15_blk;
wire    ap_ST_fsm_state16_blk;
wire    ap_ST_fsm_state17_blk;
reg    ap_ST_fsm_state18_blk;
wire    ap_ST_fsm_state19_blk;
reg    ap_ST_fsm_state20_blk;
reg    ap_ST_fsm_state21_blk;
reg    ap_ST_fsm_state22_blk;
reg    ap_ST_fsm_state23_blk;
wire    ap_ST_fsm_state24_blk;
wire    ap_ST_fsm_state25_blk;
wire    ap_ST_fsm_state26_blk;
wire    ap_ST_fsm_state27_blk;
wire    ap_ST_fsm_state28_blk;
wire    ap_ST_fsm_state29_blk;
wire    ap_ST_fsm_state30_blk;
wire    ap_ST_fsm_state31_blk;
wire    ap_ST_fsm_state32_blk;
wire    ap_ST_fsm_state33_blk;
wire    ap_ST_fsm_state34_blk;
reg    ap_ST_fsm_state35_blk;
wire    regslice_both_s_axis_spikes_V_data_V_U_apdone_blk;
wire   [31:0] s_axis_spikes_TDATA_int_regslice;
wire    s_axis_spikes_TVALID_int_regslice;
reg    s_axis_spikes_TREADY_int_regslice;
wire    regslice_both_s_axis_spikes_V_data_V_U_ack_in;
wire    regslice_both_s_axis_spikes_V_keep_V_U_apdone_blk;
wire   [3:0] s_axis_spikes_TKEEP_int_regslice;
wire    regslice_both_s_axis_spikes_V_keep_V_U_vld_out;
wire    regslice_both_s_axis_spikes_V_keep_V_U_ack_in;
wire    regslice_both_s_axis_spikes_V_strb_V_U_apdone_blk;
wire   [3:0] s_axis_spikes_TSTRB_int_regslice;
wire    regslice_both_s_axis_spikes_V_strb_V_U_vld_out;
wire    regslice_both_s_axis_spikes_V_strb_V_U_ack_in;
wire    regslice_both_s_axis_spikes_V_user_V_U_apdone_blk;
wire   [0:0] s_axis_spikes_TUSER_int_regslice;
wire    regslice_both_s_axis_spikes_V_user_V_U_vld_out;
wire    regslice_both_s_axis_spikes_V_user_V_U_ack_in;
wire    regslice_both_s_axis_spikes_V_last_V_U_apdone_blk;
wire   [0:0] s_axis_spikes_TLAST_int_regslice;
wire    regslice_both_s_axis_spikes_V_last_V_U_vld_out;
wire    regslice_both_s_axis_spikes_V_last_V_U_ack_in;
wire    regslice_both_s_axis_spikes_V_id_V_U_apdone_blk;
wire   [0:0] s_axis_spikes_TID_int_regslice;
wire    regslice_both_s_axis_spikes_V_id_V_U_vld_out;
wire    regslice_both_s_axis_spikes_V_id_V_U_ack_in;
wire    regslice_both_s_axis_spikes_V_dest_V_U_apdone_blk;
wire   [0:0] s_axis_spikes_TDEST_int_regslice;
wire    regslice_both_s_axis_spikes_V_dest_V_U_vld_out;
wire    regslice_both_s_axis_spikes_V_dest_V_U_ack_in;
wire    regslice_both_s_axis_data_V_data_V_U_apdone_blk;
wire   [31:0] s_axis_data_TDATA_int_regslice;
wire    s_axis_data_TVALID_int_regslice;
reg    s_axis_data_TREADY_int_regslice;
wire    regslice_both_s_axis_data_V_data_V_U_ack_in;
wire    regslice_both_s_axis_data_V_keep_V_U_apdone_blk;
wire   [3:0] s_axis_data_TKEEP_int_regslice;
wire    regslice_both_s_axis_data_V_keep_V_U_vld_out;
wire    regslice_both_s_axis_data_V_keep_V_U_ack_in;
wire    regslice_both_s_axis_data_V_strb_V_U_apdone_blk;
wire   [3:0] s_axis_data_TSTRB_int_regslice;
wire    regslice_both_s_axis_data_V_strb_V_U_vld_out;
wire    regslice_both_s_axis_data_V_strb_V_U_ack_in;
wire    regslice_both_s_axis_data_V_user_V_U_apdone_blk;
wire   [0:0] s_axis_data_TUSER_int_regslice;
wire    regslice_both_s_axis_data_V_user_V_U_vld_out;
wire    regslice_both_s_axis_data_V_user_V_U_ack_in;
wire    regslice_both_s_axis_data_V_last_V_U_apdone_blk;
wire   [0:0] s_axis_data_TLAST_int_regslice;
wire    regslice_both_s_axis_data_V_last_V_U_vld_out;
wire    regslice_both_s_axis_data_V_last_V_U_ack_in;
wire    regslice_both_s_axis_data_V_id_V_U_apdone_blk;
wire   [0:0] s_axis_data_TID_int_regslice;
wire    regslice_both_s_axis_data_V_id_V_U_vld_out;
wire    regslice_both_s_axis_data_V_id_V_U_ack_in;
wire    regslice_both_s_axis_data_V_dest_V_U_apdone_blk;
wire   [0:0] s_axis_data_TDEST_int_regslice;
wire    regslice_both_s_axis_data_V_dest_V_U_vld_out;
wire    regslice_both_s_axis_data_V_dest_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_data_V_U_apdone_blk;
wire   [31:0] s_axis_weights_TDATA_int_regslice;
wire    s_axis_weights_TVALID_int_regslice;
reg    s_axis_weights_TREADY_int_regslice;
wire    regslice_both_s_axis_weights_V_data_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_keep_V_U_apdone_blk;
wire   [3:0] s_axis_weights_TKEEP_int_regslice;
wire    regslice_both_s_axis_weights_V_keep_V_U_vld_out;
wire    regslice_both_s_axis_weights_V_keep_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_strb_V_U_apdone_blk;
wire   [3:0] s_axis_weights_TSTRB_int_regslice;
wire    regslice_both_s_axis_weights_V_strb_V_U_vld_out;
wire    regslice_both_s_axis_weights_V_strb_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_user_V_U_apdone_blk;
wire   [0:0] s_axis_weights_TUSER_int_regslice;
wire    regslice_both_s_axis_weights_V_user_V_U_vld_out;
wire    regslice_both_s_axis_weights_V_user_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_last_V_U_apdone_blk;
wire   [0:0] s_axis_weights_TLAST_int_regslice;
wire    regslice_both_s_axis_weights_V_last_V_U_vld_out;
wire    regslice_both_s_axis_weights_V_last_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_id_V_U_apdone_blk;
wire   [0:0] s_axis_weights_TID_int_regslice;
wire    regslice_both_s_axis_weights_V_id_V_U_vld_out;
wire    regslice_both_s_axis_weights_V_id_V_U_ack_in;
wire    regslice_both_s_axis_weights_V_dest_V_U_apdone_blk;
wire   [0:0] s_axis_weights_TDEST_int_regslice;
wire    regslice_both_s_axis_weights_V_dest_V_U_vld_out;
wire    regslice_both_s_axis_weights_V_dest_V_U_ack_in;
wire   [31:0] m_axis_spikes_TDATA_int_regslice;
reg    m_axis_spikes_TVALID_int_regslice;
wire    m_axis_spikes_TREADY_int_regslice;
wire    regslice_both_m_axis_spikes_V_data_V_U_vld_out;
wire    regslice_both_m_axis_spikes_V_keep_V_U_apdone_blk;
wire    regslice_both_m_axis_spikes_V_keep_V_U_ack_in_dummy;
wire    regslice_both_m_axis_spikes_V_keep_V_U_vld_out;
wire    regslice_both_m_axis_spikes_V_strb_V_U_apdone_blk;
wire    regslice_both_m_axis_spikes_V_strb_V_U_ack_in_dummy;
wire    regslice_both_m_axis_spikes_V_strb_V_U_vld_out;
wire    regslice_both_m_axis_spikes_V_user_V_U_apdone_blk;
wire    regslice_both_m_axis_spikes_V_user_V_U_ack_in_dummy;
wire    regslice_both_m_axis_spikes_V_user_V_U_vld_out;
wire    regslice_both_m_axis_spikes_V_last_V_U_apdone_blk;
wire    regslice_both_m_axis_spikes_V_last_V_U_ack_in_dummy;
wire    regslice_both_m_axis_spikes_V_last_V_U_vld_out;
wire    regslice_both_m_axis_spikes_V_id_V_U_apdone_blk;
wire    regslice_both_m_axis_spikes_V_id_V_U_ack_in_dummy;
wire    regslice_both_m_axis_spikes_V_id_V_U_vld_out;
wire    regslice_both_m_axis_spikes_V_dest_V_U_apdone_blk;
wire    regslice_both_m_axis_spikes_V_dest_V_U_ack_in_dummy;
wire    regslice_both_m_axis_spikes_V_dest_V_U_vld_out;
wire   [31:0] m_axis_weights_TDATA_int_regslice;
reg    m_axis_weights_TVALID_int_regslice;
wire    m_axis_weights_TREADY_int_regslice;
wire    regslice_both_m_axis_weights_V_data_V_U_vld_out;
wire    regslice_both_m_axis_weights_V_keep_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_keep_V_U_ack_in_dummy;
wire    regslice_both_m_axis_weights_V_keep_V_U_vld_out;
wire    regslice_both_m_axis_weights_V_strb_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_strb_V_U_ack_in_dummy;
wire    regslice_both_m_axis_weights_V_strb_V_U_vld_out;
wire    regslice_both_m_axis_weights_V_user_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_user_V_U_ack_in_dummy;
wire    regslice_both_m_axis_weights_V_user_V_U_vld_out;
wire    regslice_both_m_axis_weights_V_last_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_last_V_U_ack_in_dummy;
wire    regslice_both_m_axis_weights_V_last_V_U_vld_out;
wire    regslice_both_m_axis_weights_V_id_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_id_V_U_ack_in_dummy;
wire    regslice_both_m_axis_weights_V_id_V_U_vld_out;
wire    regslice_both_m_axis_weights_V_dest_V_U_apdone_blk;
wire    regslice_both_m_axis_weights_V_dest_V_U_ack_in_dummy;
wire    regslice_both_m_axis_weights_V_dest_V_U_vld_out;
reg    ap_condition_422;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 35'd1;
#0 initialized = 1'd0;
#0 last_mode = 2'd0;
#0 timestamp = 32'd0;
#0 spike_counter = 32'd0;
#0 encoder_spike_counter = 32'd0;
#0 checkpoint_col = 8'd0;
#0 encoder_frame_loaded = 1'd0;
#0 latency_window_counter = 16'd0;
#0 grp_encoder_reset_temporal_state_fu_1012_ap_start_reg = 1'b0;
#0 grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start_reg = 1'b0;
#0 grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start_reg = 1'b0;
#0 grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start_reg = 1'b0;
#0 grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start_reg = 1'b0;
#0 grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start_reg = 1'b0;
#0 grp_run_encoder_once_fu_1096_ap_start_reg = 1'b0;
#0 grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start_reg = 1'b0;
#0 grp_process_pre_spike_aer_fu_1144_ap_start_reg = 1'b0;
#0 grp_process_post_spike_aer_fu_1172_ap_start_reg = 1'b0;
#0 grp_apply_rstdp_reward_fu_1200_ap_start_reg = 1'b0;
#0 grp_decay_eligibility_traces_fu_1218_ap_start_reg = 1'b0;
#0 p_phi17_fu_436 = 1'd0;
#0 p_phi16_fu_440 = 1'd0;
#0 p_phi15_fu_444 = 8'd0;
#0 p_phi_fu_448 = 8'd0;
#0 t_fu_452 = 16'd0;
#0 empty_59_fu_456 = 1'd0;
#0 snn_enable_preg = 1'd0;
#0 snn_reset_preg = 1'd0;
#0 threshold_out_preg = 16'd0;
#0 leak_rate_out_preg = 16'd0;
#0 spike_in_valid_preg = 1'd0;
#0 spike_in_neuron_id_preg = 8'd0;
#0 spike_in_weight_preg = 8'd0;
#0 spike_out_ready_preg = 1'd0;
end

snn_top_hls_p_ZL22encoder_temporal_fired_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 1 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL22encoder_temporal_fired_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_address0),
    .ce0(p_ZL22encoder_temporal_fired_0_ce0),
    .q0(p_ZL22encoder_temporal_fired_0_q0),
    .address1(p_ZL22encoder_temporal_fired_0_address1),
    .ce1(p_ZL22encoder_temporal_fired_0_ce1),
    .we1(p_ZL22encoder_temporal_fired_0_we1),
    .d1(p_ZL22encoder_temporal_fired_0_d1),
    .q1(p_ZL22encoder_temporal_fired_0_q1)
);

snn_top_hls_p_ZL22encoder_temporal_start_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 32 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL22encoder_temporal_start_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_address0),
    .ce0(p_ZL22encoder_temporal_start_0_ce0),
    .q0(p_ZL22encoder_temporal_start_0_q0),
    .address1(p_ZL22encoder_temporal_start_0_address1),
    .ce1(p_ZL22encoder_temporal_start_0_ce1),
    .we1(p_ZL22encoder_temporal_start_0_we1),
    .d1(p_ZL22encoder_temporal_start_0_d1)
);

snn_top_hls_p_ZL22encoder_temporal_fired_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 1 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL22encoder_temporal_fired_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_address0),
    .ce0(p_ZL22encoder_temporal_fired_1_ce0),
    .q0(p_ZL22encoder_temporal_fired_1_q0),
    .address1(p_ZL22encoder_temporal_fired_1_address1),
    .ce1(p_ZL22encoder_temporal_fired_1_ce1),
    .we1(p_ZL22encoder_temporal_fired_1_we1),
    .d1(p_ZL22encoder_temporal_fired_1_d1),
    .q1(p_ZL22encoder_temporal_fired_1_q1)
);

snn_top_hls_p_ZL22encoder_temporal_start_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 32 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL22encoder_temporal_start_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_address0),
    .ce0(p_ZL22encoder_temporal_start_1_ce0),
    .q0(p_ZL22encoder_temporal_start_1_q0),
    .address1(p_ZL22encoder_temporal_start_1_address1),
    .ce1(p_ZL22encoder_temporal_start_1_ce1),
    .we1(p_ZL22encoder_temporal_start_1_we1),
    .d1(p_ZL22encoder_temporal_start_1_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
p_ZL15pre_eligibility_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL15pre_eligibility_0_address0),
    .ce0(p_ZL15pre_eligibility_0_ce0),
    .q0(p_ZL15pre_eligibility_0_q0),
    .address1(p_ZL15pre_eligibility_0_address1),
    .ce1(p_ZL15pre_eligibility_0_ce1),
    .we1(p_ZL15pre_eligibility_0_we1),
    .d1(p_ZL15pre_eligibility_0_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
p_ZL16post_eligibility_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL16post_eligibility_0_address0),
    .ce0(p_ZL16post_eligibility_0_ce0),
    .q0(p_ZL16post_eligibility_0_q0),
    .address1(p_ZL16post_eligibility_0_address1),
    .ce1(p_ZL16post_eligibility_0_ce1),
    .we1(p_ZL16post_eligibility_0_we1),
    .d1(p_ZL16post_eligibility_0_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
p_ZL15pre_eligibility_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL15pre_eligibility_1_address0),
    .ce0(p_ZL15pre_eligibility_1_ce0),
    .q0(p_ZL15pre_eligibility_1_q0),
    .address1(p_ZL15pre_eligibility_1_address1),
    .ce1(p_ZL15pre_eligibility_1_ce1),
    .we1(p_ZL15pre_eligibility_1_we1),
    .d1(p_ZL15pre_eligibility_1_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
p_ZL16post_eligibility_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL16post_eligibility_1_address0),
    .ce0(p_ZL16post_eligibility_1_ce0),
    .q0(p_ZL16post_eligibility_1_q0),
    .address1(p_ZL16post_eligibility_1_address1),
    .ce1(p_ZL16post_eligibility_1_ce1),
    .we1(p_ZL16post_eligibility_1_we1),
    .d1(p_ZL16post_eligibility_1_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
pre_traces_trace_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(pre_traces_trace_0_address0),
    .ce0(pre_traces_trace_0_ce0),
    .q0(pre_traces_trace_0_q0),
    .address1(pre_traces_trace_0_address1),
    .ce1(pre_traces_trace_0_ce1),
    .we1(pre_traces_trace_0_we1),
    .d1(pre_traces_trace_0_d1)
);

snn_top_hls_pre_traces_last_spike_time_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 16 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
pre_traces_last_spike_time_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(pre_traces_last_spike_time_0_address0),
    .ce0(pre_traces_last_spike_time_0_ce0),
    .q0(pre_traces_last_spike_time_0_q0),
    .address1(pre_traces_last_spike_time_0_address1),
    .ce1(pre_traces_last_spike_time_0_ce1),
    .we1(pre_traces_last_spike_time_0_we1),
    .d1(pre_traces_last_spike_time_0_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
post_traces_trace_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(post_traces_trace_0_address0),
    .ce0(post_traces_trace_0_ce0),
    .q0(post_traces_trace_0_q0),
    .address1(post_traces_trace_0_address1),
    .ce1(post_traces_trace_0_ce1),
    .we1(post_traces_trace_0_we1),
    .d1(post_traces_trace_0_d1)
);

snn_top_hls_pre_traces_last_spike_time_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 16 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
post_traces_last_spike_time_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(post_traces_last_spike_time_0_address0),
    .ce0(post_traces_last_spike_time_0_ce0),
    .q0(post_traces_last_spike_time_0_q0),
    .address1(post_traces_last_spike_time_0_address1),
    .ce1(post_traces_last_spike_time_0_ce1),
    .we1(post_traces_last_spike_time_0_we1),
    .d1(post_traces_last_spike_time_0_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
pre_traces_trace_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(pre_traces_trace_1_address0),
    .ce0(pre_traces_trace_1_ce0),
    .q0(pre_traces_trace_1_q0),
    .address1(pre_traces_trace_1_address1),
    .ce1(pre_traces_trace_1_ce1),
    .we1(pre_traces_trace_1_we1),
    .d1(pre_traces_trace_1_d1)
);

snn_top_hls_pre_traces_last_spike_time_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 16 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
pre_traces_last_spike_time_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(pre_traces_last_spike_time_1_address0),
    .ce0(pre_traces_last_spike_time_1_ce0),
    .q0(pre_traces_last_spike_time_1_q0),
    .address1(pre_traces_last_spike_time_1_address1),
    .ce1(pre_traces_last_spike_time_1_ce1),
    .we1(pre_traces_last_spike_time_1_we1),
    .d1(pre_traces_last_spike_time_1_d1)
);

snn_top_hls_p_ZL15pre_eligibility_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
post_traces_trace_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(post_traces_trace_1_address0),
    .ce0(post_traces_trace_1_ce0),
    .q0(post_traces_trace_1_q0),
    .address1(post_traces_trace_1_address1),
    .ce1(post_traces_trace_1_ce1),
    .we1(post_traces_trace_1_we1),
    .d1(post_traces_trace_1_d1)
);

snn_top_hls_pre_traces_last_spike_time_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 16 ),
    .AddressRange( 128 ),
    .AddressWidth( 7 ))
post_traces_last_spike_time_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(post_traces_last_spike_time_1_address0),
    .ce0(post_traces_last_spike_time_1_ce0),
    .q0(post_traces_last_spike_time_1_q0),
    .address1(post_traces_last_spike_time_1_address1),
    .ce1(post_traces_last_spike_time_1_ce1),
    .we1(post_traces_last_spike_time_1_we1),
    .d1(post_traces_last_spike_time_1_d1)
);

snn_top_hls_p_ZL17encoder_phase_acc_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 16 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL17encoder_phase_acc_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_address0),
    .ce0(p_ZL17encoder_phase_acc_0_ce0),
    .q0(p_ZL17encoder_phase_acc_0_q0),
    .address1(p_ZL17encoder_phase_acc_0_address1),
    .ce1(p_ZL17encoder_phase_acc_0_ce1),
    .we1(p_ZL17encoder_phase_acc_0_we1),
    .d1(p_ZL17encoder_phase_acc_0_d1)
);

snn_top_hls_p_ZL17encoder_phase_acc_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 16 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL17encoder_phase_acc_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_address0),
    .ce0(p_ZL17encoder_phase_acc_1_ce0),
    .q0(p_ZL17encoder_phase_acc_1_q0),
    .address1(p_ZL17encoder_phase_acc_1_address1),
    .ce1(p_ZL17encoder_phase_acc_1_ce1),
    .we1(p_ZL17encoder_phase_acc_1_we1),
    .d1(p_ZL17encoder_phase_acc_1_d1)
);

snn_top_hls_p_ZL13weight_memory_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 32768 ),
    .AddressWidth( 15 ))
p_ZL13weight_memory_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL13weight_memory_0_address0),
    .ce0(p_ZL13weight_memory_0_ce0),
    .q0(p_ZL13weight_memory_0_q0),
    .address1(p_ZL13weight_memory_0_address1),
    .ce1(p_ZL13weight_memory_0_ce1),
    .we1(p_ZL13weight_memory_0_we1),
    .d1(p_ZL13weight_memory_0_d1),
    .q1(p_ZL13weight_memory_0_q1)
);

snn_top_hls_p_ZL13weight_memory_0_RAM_2P_BRAM_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 32768 ),
    .AddressWidth( 15 ))
p_ZL13weight_memory_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL13weight_memory_1_address0),
    .ce0(p_ZL13weight_memory_1_ce0),
    .q0(p_ZL13weight_memory_1_q0),
    .address1(p_ZL13weight_memory_1_address1),
    .ce1(p_ZL13weight_memory_1_ce1),
    .we1(p_ZL13weight_memory_1_we1),
    .d1(p_ZL13weight_memory_1_d1),
    .q1(p_ZL13weight_memory_1_q1)
);

snn_top_hls_p_ZL13encoder_frame_0_RAM_AUTO_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL13encoder_frame_0_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL13encoder_frame_0_address0),
    .ce0(p_ZL13encoder_frame_0_ce0),
    .we0(p_ZL13encoder_frame_0_we0),
    .d0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_d0),
    .q0(p_ZL13encoder_frame_0_q0),
    .address1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_address1),
    .ce1(p_ZL13encoder_frame_0_ce1),
    .we1(p_ZL13encoder_frame_0_we1),
    .d1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_d1)
);

snn_top_hls_p_ZL13encoder_frame_0_RAM_AUTO_1R1W #(
    .DataWidth( 8 ),
    .AddressRange( 392 ),
    .AddressWidth( 9 ))
p_ZL13encoder_frame_1_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(p_ZL13encoder_frame_1_address0),
    .ce0(p_ZL13encoder_frame_1_ce0),
    .we0(p_ZL13encoder_frame_1_we0),
    .d0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_d0),
    .q0(p_ZL13encoder_frame_1_q0),
    .address1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_address1),
    .ce1(p_ZL13encoder_frame_1_ce1),
    .we1(p_ZL13encoder_frame_1_we1),
    .d1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_d1)
);

snn_top_hls_process_pre_spike_aer_Pipeline_LTD_LOOP_EXP_DECAY_LUT_ROM_AUTO_1R #(
    .DataWidth( 8 ),
    .AddressRange( 16 ),
    .AddressWidth( 4 ))
EXP_DECAY_LUT_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .address0(EXP_DECAY_LUT_address0),
    .ce0(EXP_DECAY_LUT_ce0),
    .q0(EXP_DECAY_LUT_q0)
);

snn_top_hls_encoder_reset_temporal_state grp_encoder_reset_temporal_state_fu_1012(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_encoder_reset_temporal_state_fu_1012_ap_start),
    .ap_done(grp_encoder_reset_temporal_state_fu_1012_ap_done),
    .ap_idle(grp_encoder_reset_temporal_state_fu_1012_ap_idle),
    .ap_ready(grp_encoder_reset_temporal_state_fu_1012_ap_ready),
    .now_val(grp_encoder_reset_temporal_state_fu_1012_now_val),
    .p_ZL22encoder_temporal_fired_0_address1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_address1),
    .p_ZL22encoder_temporal_fired_0_ce1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_ce1),
    .p_ZL22encoder_temporal_fired_0_we1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_we1),
    .p_ZL22encoder_temporal_fired_0_d1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_d1),
    .p_ZL22encoder_temporal_start_0_address1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_address1),
    .p_ZL22encoder_temporal_start_0_ce1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_ce1),
    .p_ZL22encoder_temporal_start_0_we1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_we1),
    .p_ZL22encoder_temporal_start_0_d1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_d1),
    .p_ZL22encoder_temporal_fired_1_address1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_address1),
    .p_ZL22encoder_temporal_fired_1_ce1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_ce1),
    .p_ZL22encoder_temporal_fired_1_we1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_we1),
    .p_ZL22encoder_temporal_fired_1_d1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_d1),
    .p_ZL22encoder_temporal_start_1_address1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_address1),
    .p_ZL22encoder_temporal_start_1_ce1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_ce1),
    .p_ZL22encoder_temporal_start_1_we1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_we1),
    .p_ZL22encoder_temporal_start_1_d1(grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_d1)
);

snn_top_hls_snn_top_hls_Pipeline_RESET_ELIG grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start),
    .ap_done(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_done),
    .ap_idle(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_idle),
    .ap_ready(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_ready),
    .p_ZL15pre_eligibility_0_address1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_address1),
    .p_ZL15pre_eligibility_0_ce1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_ce1),
    .p_ZL15pre_eligibility_0_we1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_we1),
    .p_ZL15pre_eligibility_0_d1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_d1),
    .p_ZL16post_eligibility_0_address1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_address1),
    .p_ZL16post_eligibility_0_ce1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_ce1),
    .p_ZL16post_eligibility_0_we1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_we1),
    .p_ZL16post_eligibility_0_d1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_d1),
    .p_ZL15pre_eligibility_1_address1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_address1),
    .p_ZL15pre_eligibility_1_ce1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_ce1),
    .p_ZL15pre_eligibility_1_we1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_we1),
    .p_ZL15pre_eligibility_1_d1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_d1),
    .p_ZL16post_eligibility_1_address1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_address1),
    .p_ZL16post_eligibility_1_ce1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_ce1),
    .p_ZL16post_eligibility_1_we1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_we1),
    .p_ZL16post_eligibility_1_d1(grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_d1)
);

snn_top_hls_snn_top_hls_Pipeline_RESET_TRACES grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start),
    .ap_done(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_done),
    .ap_idle(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_idle),
    .ap_ready(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_ready),
    .pre_traces_trace_0_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_address1),
    .pre_traces_trace_0_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_ce1),
    .pre_traces_trace_0_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_we1),
    .pre_traces_trace_0_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_d1),
    .pre_traces_last_spike_time_0_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_address1),
    .pre_traces_last_spike_time_0_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_ce1),
    .pre_traces_last_spike_time_0_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_we1),
    .pre_traces_last_spike_time_0_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_d1),
    .post_traces_trace_0_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_address1),
    .post_traces_trace_0_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_ce1),
    .post_traces_trace_0_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_we1),
    .post_traces_trace_0_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_d1),
    .post_traces_last_spike_time_0_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_address1),
    .post_traces_last_spike_time_0_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_ce1),
    .post_traces_last_spike_time_0_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_we1),
    .post_traces_last_spike_time_0_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_d1),
    .pre_traces_trace_1_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_address1),
    .pre_traces_trace_1_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_ce1),
    .pre_traces_trace_1_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_we1),
    .pre_traces_trace_1_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_d1),
    .pre_traces_last_spike_time_1_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_address1),
    .pre_traces_last_spike_time_1_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_ce1),
    .pre_traces_last_spike_time_1_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_we1),
    .pre_traces_last_spike_time_1_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_d1),
    .post_traces_trace_1_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_address1),
    .post_traces_trace_1_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_ce1),
    .post_traces_trace_1_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_we1),
    .post_traces_trace_1_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_d1),
    .post_traces_last_spike_time_1_address1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_address1),
    .post_traces_last_spike_time_1_ce1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_ce1),
    .post_traces_last_spike_time_1_we1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_we1),
    .post_traces_last_spike_time_1_d1(grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_d1)
);

snn_top_hls_snn_top_hls_Pipeline_RESET_ENCODER grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start),
    .ap_done(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_done),
    .ap_idle(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_idle),
    .ap_ready(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_ready),
    .p_ZL17encoder_phase_acc_0_address1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_address1),
    .p_ZL17encoder_phase_acc_0_ce1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_ce1),
    .p_ZL17encoder_phase_acc_0_we1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_we1),
    .p_ZL17encoder_phase_acc_0_d1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_d1),
    .p_ZL17encoder_phase_acc_1_address1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_address1),
    .p_ZL17encoder_phase_acc_1_ce1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_ce1),
    .p_ZL17encoder_phase_acc_1_we1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_we1),
    .p_ZL17encoder_phase_acc_1_d1(grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_d1)
);

snn_top_hls_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start),
    .ap_done(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_done),
    .ap_idle(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_idle),
    .ap_ready(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_ready),
    .p_ZL13weight_memory_0_address1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_address1),
    .p_ZL13weight_memory_0_ce1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_ce1),
    .p_ZL13weight_memory_0_we1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_we1),
    .p_ZL13weight_memory_0_d1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_d1),
    .p_ZL13weight_memory_1_address1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_address1),
    .p_ZL13weight_memory_1_ce1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_ce1),
    .p_ZL13weight_memory_1_we1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_we1),
    .p_ZL13weight_memory_1_d1(grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_d1)
);

snn_top_hls_snn_top_hls_Pipeline_LOAD_FRAME grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start),
    .ap_done(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_done),
    .ap_idle(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_idle),
    .ap_ready(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_ready),
    .s_axis_data_TVALID(s_axis_data_TVALID_int_regslice),
    .s_axis_data_TDATA(s_axis_data_TDATA_int_regslice),
    .s_axis_data_TREADY(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_s_axis_data_TREADY),
    .s_axis_data_TKEEP(s_axis_data_TKEEP_int_regslice),
    .s_axis_data_TSTRB(s_axis_data_TSTRB_int_regslice),
    .s_axis_data_TUSER(s_axis_data_TUSER_int_regslice),
    .s_axis_data_TLAST(s_axis_data_TLAST_int_regslice),
    .s_axis_data_TID(s_axis_data_TID_int_regslice),
    .s_axis_data_TDEST(s_axis_data_TDEST_int_regslice),
    .p_ZL13encoder_frame_0_address0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_address0),
    .p_ZL13encoder_frame_0_ce0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_ce0),
    .p_ZL13encoder_frame_0_we0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_we0),
    .p_ZL13encoder_frame_0_d0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_d0),
    .p_ZL13encoder_frame_0_address1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_address1),
    .p_ZL13encoder_frame_0_ce1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_ce1),
    .p_ZL13encoder_frame_0_we1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_we1),
    .p_ZL13encoder_frame_0_d1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_d1),
    .p_ZL13encoder_frame_1_address0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_address0),
    .p_ZL13encoder_frame_1_ce0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_ce0),
    .p_ZL13encoder_frame_1_we0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_we0),
    .p_ZL13encoder_frame_1_d0(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_d0),
    .p_ZL13encoder_frame_1_address1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_address1),
    .p_ZL13encoder_frame_1_ce1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_ce1),
    .p_ZL13encoder_frame_1_we1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_we1),
    .p_ZL13encoder_frame_1_d1(grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_d1)
);

snn_top_hls_run_encoder_once grp_run_encoder_once_fu_1096(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_run_encoder_once_fu_1096_ap_start),
    .ap_done(grp_run_encoder_once_fu_1096_ap_done),
    .ap_idle(grp_run_encoder_once_fu_1096_ap_idle),
    .ap_ready(grp_run_encoder_once_fu_1096_ap_ready),
    .config_encoding_type_val(encoder_config_encoding_type_reg_2054),
    .config_two_neuron_enable_val(encoder_config_two_neuron_enable_reg_2059),
    .config_baseline_val(encoder_config_baseline_reg_2064),
    .config_rate_scale_val(encoder_config_rate_scale_reg_2069),
    .config_latency_window_val(encoder_config_latency_window_reg_2074),
    .config_delta_threshold_val(encoder_config_delta_threshold_reg_2079),
    .config_delta_decay_val(encoder_config_delta_decay_reg_2084),
    .config_num_channels_val(encoder_config_num_channels_reg_2089),
    .config_default_weight_val(encoder_config_default_weight_reg_2094),
    .time_r(reg_1248),
    .encoder_spikes_din(grp_run_encoder_once_fu_1096_encoder_spikes_din),
    .encoder_spikes_full_n(encoder_spikes_full_n),
    .encoder_spikes_write(grp_run_encoder_once_fu_1096_encoder_spikes_write),
    .encoder_frame_loaded(encoder_frame_loaded),
    .latency_window_counter_i(latency_window_counter),
    .latency_window_counter_o(grp_run_encoder_once_fu_1096_latency_window_counter_o),
    .latency_window_counter_o_ap_vld(grp_run_encoder_once_fu_1096_latency_window_counter_o_ap_vld),
    .p_ZL13encoder_frame_0_address0(grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_0_address0),
    .p_ZL13encoder_frame_0_ce0(grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_0_ce0),
    .p_ZL13encoder_frame_0_q0(p_ZL13encoder_frame_0_q0),
    .encoder_spike_counter_i(encoder_spike_counter),
    .encoder_spike_counter_o(grp_run_encoder_once_fu_1096_encoder_spike_counter_o),
    .encoder_spike_counter_o_ap_vld(grp_run_encoder_once_fu_1096_encoder_spike_counter_o_ap_vld),
    .p_ZL22encoder_temporal_fired_1_address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_address0),
    .p_ZL22encoder_temporal_fired_1_ce0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_ce0),
    .p_ZL22encoder_temporal_fired_1_q0(p_ZL22encoder_temporal_fired_1_q0),
    .p_ZL22encoder_temporal_fired_1_address1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_address1),
    .p_ZL22encoder_temporal_fired_1_ce1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_ce1),
    .p_ZL22encoder_temporal_fired_1_we1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_we1),
    .p_ZL22encoder_temporal_fired_1_d1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_d1),
    .p_ZL22encoder_temporal_fired_1_q1(p_ZL22encoder_temporal_fired_1_q1),
    .p_ZL22encoder_temporal_fired_0_address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_address0),
    .p_ZL22encoder_temporal_fired_0_ce0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_ce0),
    .p_ZL22encoder_temporal_fired_0_q0(p_ZL22encoder_temporal_fired_0_q0),
    .p_ZL22encoder_temporal_fired_0_address1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_address1),
    .p_ZL22encoder_temporal_fired_0_ce1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_ce1),
    .p_ZL22encoder_temporal_fired_0_we1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_we1),
    .p_ZL22encoder_temporal_fired_0_d1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_d1),
    .p_ZL22encoder_temporal_fired_0_q1(p_ZL22encoder_temporal_fired_0_q1),
    .p_ZL22encoder_temporal_start_0_address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_address0),
    .p_ZL22encoder_temporal_start_0_ce0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_ce0),
    .p_ZL22encoder_temporal_start_0_q0(p_ZL22encoder_temporal_start_0_q0),
    .p_ZL22encoder_temporal_start_0_address1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_address1),
    .p_ZL22encoder_temporal_start_0_ce1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_ce1),
    .p_ZL22encoder_temporal_start_0_we1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_we1),
    .p_ZL22encoder_temporal_start_0_d1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_d1),
    .p_ZL22encoder_temporal_start_1_address0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_address0),
    .p_ZL22encoder_temporal_start_1_ce0(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_ce0),
    .p_ZL22encoder_temporal_start_1_q0(p_ZL22encoder_temporal_start_1_q0),
    .p_ZL22encoder_temporal_start_1_address1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_address1),
    .p_ZL22encoder_temporal_start_1_ce1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_ce1),
    .p_ZL22encoder_temporal_start_1_we1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_we1),
    .p_ZL22encoder_temporal_start_1_d1(grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_d1),
    .p_ZL17encoder_phase_acc_1_address0(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_address0),
    .p_ZL17encoder_phase_acc_1_ce0(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_ce0),
    .p_ZL17encoder_phase_acc_1_q0(p_ZL17encoder_phase_acc_1_q0),
    .p_ZL17encoder_phase_acc_1_address1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_address1),
    .p_ZL17encoder_phase_acc_1_ce1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_ce1),
    .p_ZL17encoder_phase_acc_1_we1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_we1),
    .p_ZL17encoder_phase_acc_1_d1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_d1),
    .p_ZL17encoder_phase_acc_0_address0(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_address0),
    .p_ZL17encoder_phase_acc_0_ce0(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_ce0),
    .p_ZL17encoder_phase_acc_0_q0(p_ZL17encoder_phase_acc_0_q0),
    .p_ZL17encoder_phase_acc_0_address1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_address1),
    .p_ZL17encoder_phase_acc_0_ce1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_ce1),
    .p_ZL17encoder_phase_acc_0_we1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_we1),
    .p_ZL17encoder_phase_acc_0_d1(grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_d1),
    .p_ZL13encoder_frame_1_address0(grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_1_address0),
    .p_ZL13encoder_frame_1_ce0(grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_1_ce0),
    .p_ZL13encoder_frame_1_q0(p_ZL13encoder_frame_1_q0)
);

snn_top_hls_snn_top_hls_Pipeline_WEIGHT_SUM grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start),
    .ap_done(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_done),
    .ap_idle(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_idle),
    .ap_ready(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_ready),
    .weight_sum_out(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_weight_sum_out),
    .weight_sum_out_ap_vld(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_weight_sum_out_ap_vld),
    .p_ZL13weight_memory_0_address0(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_address0),
    .p_ZL13weight_memory_0_ce0(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_ce0),
    .p_ZL13weight_memory_0_q0(p_ZL13weight_memory_0_q0),
    .p_ZL13weight_memory_0_address1(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_address1),
    .p_ZL13weight_memory_0_ce1(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_ce1),
    .p_ZL13weight_memory_0_q1(p_ZL13weight_memory_0_q1),
    .p_ZL13weight_memory_1_address0(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_address0),
    .p_ZL13weight_memory_1_ce0(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_ce0),
    .p_ZL13weight_memory_1_q0(p_ZL13weight_memory_1_q0),
    .p_ZL13weight_memory_1_address1(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_address1),
    .p_ZL13weight_memory_1_ce1(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_ce1),
    .p_ZL13weight_memory_1_q1(p_ZL13weight_memory_1_q1)
);

snn_top_hls_process_pre_spike_aer grp_process_pre_spike_aer_fu_1144(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_process_pre_spike_aer_fu_1144_ap_start),
    .ap_done(grp_process_pre_spike_aer_fu_1144_ap_done),
    .ap_idle(grp_process_pre_spike_aer_fu_1144_ap_idle),
    .ap_ready(grp_process_pre_spike_aer_fu_1144_ap_ready),
    .pre_id(trunc_ln846_reg_2328),
    .current_time(trunc_ln854_reg_2339),
    .pre_traces_trace_0_address0(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_address0),
    .pre_traces_trace_0_ce0(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_ce0),
    .pre_traces_trace_0_q0(pre_traces_trace_0_q0),
    .pre_traces_trace_0_address1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_address1),
    .pre_traces_trace_0_ce1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_ce1),
    .pre_traces_trace_0_we1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_we1),
    .pre_traces_trace_0_d1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_d1),
    .pre_traces_trace_1_address0(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_address0),
    .pre_traces_trace_1_ce0(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_ce0),
    .pre_traces_trace_1_q0(pre_traces_trace_1_q0),
    .pre_traces_trace_1_address1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_address1),
    .pre_traces_trace_1_ce1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_ce1),
    .pre_traces_trace_1_we1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_we1),
    .pre_traces_trace_1_d1(grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_d1),
    .pre_traces_last_spike_time_0_address0(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_address0),
    .pre_traces_last_spike_time_0_ce0(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_ce0),
    .pre_traces_last_spike_time_0_q0(pre_traces_last_spike_time_0_q0),
    .pre_traces_last_spike_time_0_address1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_address1),
    .pre_traces_last_spike_time_0_ce1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_ce1),
    .pre_traces_last_spike_time_0_we1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_we1),
    .pre_traces_last_spike_time_0_d1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_d1),
    .pre_traces_last_spike_time_1_address0(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_address0),
    .pre_traces_last_spike_time_1_ce0(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_ce0),
    .pre_traces_last_spike_time_1_q0(pre_traces_last_spike_time_1_q0),
    .pre_traces_last_spike_time_1_address1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_address1),
    .pre_traces_last_spike_time_1_ce1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_ce1),
    .pre_traces_last_spike_time_1_we1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_we1),
    .pre_traces_last_spike_time_1_d1(grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_d1),
    .EXP_DECAY_LUT_address0(grp_process_pre_spike_aer_fu_1144_EXP_DECAY_LUT_address0),
    .EXP_DECAY_LUT_ce0(grp_process_pre_spike_aer_fu_1144_EXP_DECAY_LUT_ce0),
    .EXP_DECAY_LUT_q0(EXP_DECAY_LUT_q0),
    .post_traces_trace_1_address0(grp_process_pre_spike_aer_fu_1144_post_traces_trace_1_address0),
    .post_traces_trace_1_ce0(grp_process_pre_spike_aer_fu_1144_post_traces_trace_1_ce0),
    .post_traces_trace_1_q0(post_traces_trace_1_q0),
    .post_traces_last_spike_time_1_address0(grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_1_address0),
    .post_traces_last_spike_time_1_ce0(grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_1_ce0),
    .post_traces_last_spike_time_1_q0(post_traces_last_spike_time_1_q0),
    .post_traces_trace_0_address0(grp_process_pre_spike_aer_fu_1144_post_traces_trace_0_address0),
    .post_traces_trace_0_ce0(grp_process_pre_spike_aer_fu_1144_post_traces_trace_0_ce0),
    .post_traces_trace_0_q0(post_traces_trace_0_q0),
    .post_traces_last_spike_time_0_address0(grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_0_address0),
    .post_traces_last_spike_time_0_ce0(grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_0_ce0),
    .post_traces_last_spike_time_0_q0(post_traces_last_spike_time_0_q0),
    .p_ZL13weight_memory_0_address0(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_address0),
    .p_ZL13weight_memory_0_ce0(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_ce0),
    .p_ZL13weight_memory_0_q0(p_ZL13weight_memory_0_q0),
    .p_ZL13weight_memory_0_address1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_address1),
    .p_ZL13weight_memory_0_ce1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_ce1),
    .p_ZL13weight_memory_0_we1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_we1),
    .p_ZL13weight_memory_0_d1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_d1),
    .p_ZL13weight_memory_1_address0(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_address0),
    .p_ZL13weight_memory_1_ce0(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_ce0),
    .p_ZL13weight_memory_1_q0(p_ZL13weight_memory_1_q0),
    .p_ZL13weight_memory_1_address1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_address1),
    .p_ZL13weight_memory_1_ce1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_ce1),
    .p_ZL13weight_memory_1_we1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_we1),
    .p_ZL13weight_memory_1_d1(grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_d1)
);

snn_top_hls_process_post_spike_aer grp_process_post_spike_aer_fu_1172(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_process_post_spike_aer_fu_1172_ap_start),
    .ap_done(grp_process_post_spike_aer_fu_1172_ap_done),
    .ap_idle(grp_process_post_spike_aer_fu_1172_ap_idle),
    .ap_ready(grp_process_post_spike_aer_fu_1172_ap_ready),
    .post_id(spike_out_neuron_id_read_reg_2012),
    .current_time(trunc_ln883_reg_2380),
    .post_traces_trace_0_address0(grp_process_post_spike_aer_fu_1172_post_traces_trace_0_address0),
    .post_traces_trace_0_ce0(grp_process_post_spike_aer_fu_1172_post_traces_trace_0_ce0),
    .post_traces_trace_0_q0(post_traces_trace_0_q0),
    .post_traces_trace_0_address1(grp_process_post_spike_aer_fu_1172_post_traces_trace_0_address1),
    .post_traces_trace_0_ce1(grp_process_post_spike_aer_fu_1172_post_traces_trace_0_ce1),
    .post_traces_trace_0_we1(grp_process_post_spike_aer_fu_1172_post_traces_trace_0_we1),
    .post_traces_trace_0_d1(grp_process_post_spike_aer_fu_1172_post_traces_trace_0_d1),
    .post_traces_trace_1_address0(grp_process_post_spike_aer_fu_1172_post_traces_trace_1_address0),
    .post_traces_trace_1_ce0(grp_process_post_spike_aer_fu_1172_post_traces_trace_1_ce0),
    .post_traces_trace_1_q0(post_traces_trace_1_q0),
    .post_traces_trace_1_address1(grp_process_post_spike_aer_fu_1172_post_traces_trace_1_address1),
    .post_traces_trace_1_ce1(grp_process_post_spike_aer_fu_1172_post_traces_trace_1_ce1),
    .post_traces_trace_1_we1(grp_process_post_spike_aer_fu_1172_post_traces_trace_1_we1),
    .post_traces_trace_1_d1(grp_process_post_spike_aer_fu_1172_post_traces_trace_1_d1),
    .post_traces_last_spike_time_0_address0(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_address0),
    .post_traces_last_spike_time_0_ce0(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_ce0),
    .post_traces_last_spike_time_0_q0(post_traces_last_spike_time_0_q0),
    .post_traces_last_spike_time_0_address1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_address1),
    .post_traces_last_spike_time_0_ce1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_ce1),
    .post_traces_last_spike_time_0_we1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_we1),
    .post_traces_last_spike_time_0_d1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_d1),
    .post_traces_last_spike_time_1_address0(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_address0),
    .post_traces_last_spike_time_1_ce0(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_ce0),
    .post_traces_last_spike_time_1_q0(post_traces_last_spike_time_1_q0),
    .post_traces_last_spike_time_1_address1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_address1),
    .post_traces_last_spike_time_1_ce1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_ce1),
    .post_traces_last_spike_time_1_we1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_we1),
    .post_traces_last_spike_time_1_d1(grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_d1),
    .EXP_DECAY_LUT_address0(grp_process_post_spike_aer_fu_1172_EXP_DECAY_LUT_address0),
    .EXP_DECAY_LUT_ce0(grp_process_post_spike_aer_fu_1172_EXP_DECAY_LUT_ce0),
    .EXP_DECAY_LUT_q0(EXP_DECAY_LUT_q0),
    .pre_traces_trace_1_address0(grp_process_post_spike_aer_fu_1172_pre_traces_trace_1_address0),
    .pre_traces_trace_1_ce0(grp_process_post_spike_aer_fu_1172_pre_traces_trace_1_ce0),
    .pre_traces_trace_1_q0(pre_traces_trace_1_q0),
    .pre_traces_last_spike_time_1_address0(grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_1_address0),
    .pre_traces_last_spike_time_1_ce0(grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_1_ce0),
    .pre_traces_last_spike_time_1_q0(pre_traces_last_spike_time_1_q0),
    .pre_traces_trace_0_address0(grp_process_post_spike_aer_fu_1172_pre_traces_trace_0_address0),
    .pre_traces_trace_0_ce0(grp_process_post_spike_aer_fu_1172_pre_traces_trace_0_ce0),
    .pre_traces_trace_0_q0(pre_traces_trace_0_q0),
    .pre_traces_last_spike_time_0_address0(grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_0_address0),
    .pre_traces_last_spike_time_0_ce0(grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_0_ce0),
    .pre_traces_last_spike_time_0_q0(pre_traces_last_spike_time_0_q0),
    .p_ZL13weight_memory_0_address0(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_address0),
    .p_ZL13weight_memory_0_ce0(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_ce0),
    .p_ZL13weight_memory_0_q0(p_ZL13weight_memory_0_q0),
    .p_ZL13weight_memory_0_address1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_address1),
    .p_ZL13weight_memory_0_ce1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_ce1),
    .p_ZL13weight_memory_0_we1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_we1),
    .p_ZL13weight_memory_0_d1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_d1),
    .p_ZL13weight_memory_1_address0(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_address0),
    .p_ZL13weight_memory_1_ce0(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_ce0),
    .p_ZL13weight_memory_1_q0(p_ZL13weight_memory_1_q0),
    .p_ZL13weight_memory_1_address1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_address1),
    .p_ZL13weight_memory_1_ce1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_ce1),
    .p_ZL13weight_memory_1_we1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_we1),
    .p_ZL13weight_memory_1_d1(grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_d1)
);

snn_top_hls_apply_rstdp_reward grp_apply_rstdp_reward_fu_1200(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_apply_rstdp_reward_fu_1200_ap_start),
    .ap_done(grp_apply_rstdp_reward_fu_1200_ap_done),
    .ap_idle(grp_apply_rstdp_reward_fu_1200_ap_idle),
    .ap_ready(grp_apply_rstdp_reward_fu_1200_ap_ready),
    .reward_signal(reward_signal_read_reg_2029),
    .params_rstdp_enable_val(learning_params_rstdp_enable_reg_2047),
    .p_ZL15pre_eligibility_0_address0(grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_0_address0),
    .p_ZL15pre_eligibility_0_ce0(grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_0_ce0),
    .p_ZL15pre_eligibility_0_q0(p_ZL15pre_eligibility_0_q0),
    .p_ZL15pre_eligibility_1_address0(grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_1_address0),
    .p_ZL15pre_eligibility_1_ce0(grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_1_ce0),
    .p_ZL15pre_eligibility_1_q0(p_ZL15pre_eligibility_1_q0),
    .p_ZL16post_eligibility_0_address0(grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_0_address0),
    .p_ZL16post_eligibility_0_ce0(grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_0_ce0),
    .p_ZL16post_eligibility_0_q0(p_ZL16post_eligibility_0_q0),
    .p_ZL16post_eligibility_1_address0(grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_1_address0),
    .p_ZL16post_eligibility_1_ce0(grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_1_ce0),
    .p_ZL16post_eligibility_1_q0(p_ZL16post_eligibility_1_q0),
    .p_ZL13weight_memory_0_address0(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_address0),
    .p_ZL13weight_memory_0_ce0(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_ce0),
    .p_ZL13weight_memory_0_q0(p_ZL13weight_memory_0_q0),
    .p_ZL13weight_memory_0_address1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_address1),
    .p_ZL13weight_memory_0_ce1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_ce1),
    .p_ZL13weight_memory_0_we1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_we1),
    .p_ZL13weight_memory_0_d1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_d1),
    .p_ZL13weight_memory_1_address0(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_address0),
    .p_ZL13weight_memory_1_ce0(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_ce0),
    .p_ZL13weight_memory_1_q0(p_ZL13weight_memory_1_q0),
    .p_ZL13weight_memory_1_address1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_address1),
    .p_ZL13weight_memory_1_ce1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_ce1),
    .p_ZL13weight_memory_1_we1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_we1),
    .p_ZL13weight_memory_1_d1(grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_d1)
);

snn_top_hls_decay_eligibility_traces grp_decay_eligibility_traces_fu_1218(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .ap_start(grp_decay_eligibility_traces_fu_1218_ap_start),
    .ap_done(grp_decay_eligibility_traces_fu_1218_ap_done),
    .ap_idle(grp_decay_eligibility_traces_fu_1218_ap_idle),
    .ap_ready(grp_decay_eligibility_traces_fu_1218_ap_ready),
    .p_ZL15pre_eligibility_0_address0(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_address0),
    .p_ZL15pre_eligibility_0_ce0(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_ce0),
    .p_ZL15pre_eligibility_0_q0(p_ZL15pre_eligibility_0_q0),
    .p_ZL15pre_eligibility_0_address1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_address1),
    .p_ZL15pre_eligibility_0_ce1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_ce1),
    .p_ZL15pre_eligibility_0_we1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_we1),
    .p_ZL15pre_eligibility_0_d1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_d1),
    .p_ZL15pre_eligibility_1_address0(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_address0),
    .p_ZL15pre_eligibility_1_ce0(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_ce0),
    .p_ZL15pre_eligibility_1_q0(p_ZL15pre_eligibility_1_q0),
    .p_ZL15pre_eligibility_1_address1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_address1),
    .p_ZL15pre_eligibility_1_ce1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_ce1),
    .p_ZL15pre_eligibility_1_we1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_we1),
    .p_ZL15pre_eligibility_1_d1(grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_d1),
    .p_ZL16post_eligibility_0_address0(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_address0),
    .p_ZL16post_eligibility_0_ce0(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_ce0),
    .p_ZL16post_eligibility_0_q0(p_ZL16post_eligibility_0_q0),
    .p_ZL16post_eligibility_0_address1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_address1),
    .p_ZL16post_eligibility_0_ce1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_ce1),
    .p_ZL16post_eligibility_0_we1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_we1),
    .p_ZL16post_eligibility_0_d1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_d1),
    .p_ZL16post_eligibility_1_address0(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_address0),
    .p_ZL16post_eligibility_1_ce0(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_ce0),
    .p_ZL16post_eligibility_1_q0(p_ZL16post_eligibility_1_q0),
    .p_ZL16post_eligibility_1_address1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_address1),
    .p_ZL16post_eligibility_1_ce1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_ce1),
    .p_ZL16post_eligibility_1_we1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_we1),
    .p_ZL16post_eligibility_1_d1(grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_d1)
);

snn_top_hls_ctrl_s_axi #(
    .C_S_AXI_ADDR_WIDTH( C_S_AXI_CTRL_ADDR_WIDTH ),
    .C_S_AXI_DATA_WIDTH( C_S_AXI_CTRL_DATA_WIDTH ))
ctrl_s_axi_U(
    .AWVALID(s_axi_ctrl_AWVALID),
    .AWREADY(s_axi_ctrl_AWREADY),
    .AWADDR(s_axi_ctrl_AWADDR),
    .WVALID(s_axi_ctrl_WVALID),
    .WREADY(s_axi_ctrl_WREADY),
    .WDATA(s_axi_ctrl_WDATA),
    .WSTRB(s_axi_ctrl_WSTRB),
    .ARVALID(s_axi_ctrl_ARVALID),
    .ARREADY(s_axi_ctrl_ARREADY),
    .ARADDR(s_axi_ctrl_ARADDR),
    .RVALID(s_axi_ctrl_RVALID),
    .RREADY(s_axi_ctrl_RREADY),
    .RDATA(s_axi_ctrl_RDATA),
    .RRESP(s_axi_ctrl_RRESP),
    .BVALID(s_axi_ctrl_BVALID),
    .BREADY(s_axi_ctrl_BREADY),
    .BRESP(s_axi_ctrl_BRESP),
    .ACLK(ap_clk),
    .ARESET(ap_rst_n_inv),
    .ACLK_EN(1'b1),
    .ctrl_reg(ctrl_reg),
    .config_reg(config_reg),
    .mode_reg(mode_reg),
    .time_steps_reg(time_steps_reg),
    .learning_params(learning_params),
    .encoder_config(encoder_config),
    .status_reg(status_reg),
    .status_reg_ap_vld(status_reg_ap_vld),
    .spike_count_reg(spike_counter),
    .spike_count_reg_ap_vld(spike_count_reg_ap_vld),
    .weight_sum_reg(weight_sum_reg),
    .weight_sum_reg_ap_vld(weight_sum_reg_ap_vld),
    .version_reg(32'd539300357),
    .version_reg_ap_vld(version_reg_ap_vld),
    .reward_signal(reward_signal),
    .ap_start(ap_start),
    .interrupt(interrupt),
    .ap_ready(ap_ready),
    .ap_done(ap_done),
    .ap_idle(ap_idle)
);

snn_top_hls_fifo_w41_d32_A encoder_spikes_fifo_U(
    .clk(ap_clk),
    .reset(ap_rst_n_inv),
    .if_read_ce(1'b1),
    .if_write_ce(1'b1),
    .if_din(grp_run_encoder_once_fu_1096_encoder_spikes_din),
    .if_full_n(encoder_spikes_full_n),
    .if_write(encoder_spikes_write),
    .if_dout(encoder_spikes_dout),
    .if_empty_n(encoder_spikes_empty_n),
    .if_read(encoder_spikes_read)
);

snn_top_hls_regslice_both #(
    .DataWidth( 32 ))
regslice_both_s_axis_spikes_V_data_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TDATA),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_data_V_U_ack_in),
    .data_out(s_axis_spikes_TDATA_int_regslice),
    .vld_out(s_axis_spikes_TVALID_int_regslice),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_data_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_s_axis_spikes_V_keep_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TKEEP),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_keep_V_U_ack_in),
    .data_out(s_axis_spikes_TKEEP_int_regslice),
    .vld_out(regslice_both_s_axis_spikes_V_keep_V_U_vld_out),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_keep_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_s_axis_spikes_V_strb_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TSTRB),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_strb_V_U_ack_in),
    .data_out(s_axis_spikes_TSTRB_int_regslice),
    .vld_out(regslice_both_s_axis_spikes_V_strb_V_U_vld_out),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_strb_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_spikes_V_user_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TUSER),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_user_V_U_ack_in),
    .data_out(s_axis_spikes_TUSER_int_regslice),
    .vld_out(regslice_both_s_axis_spikes_V_user_V_U_vld_out),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_user_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_spikes_V_last_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TLAST),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_last_V_U_ack_in),
    .data_out(s_axis_spikes_TLAST_int_regslice),
    .vld_out(regslice_both_s_axis_spikes_V_last_V_U_vld_out),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_last_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_spikes_V_id_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TID),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_id_V_U_ack_in),
    .data_out(s_axis_spikes_TID_int_regslice),
    .vld_out(regslice_both_s_axis_spikes_V_id_V_U_vld_out),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_id_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_spikes_V_dest_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_spikes_TDEST),
    .vld_in(s_axis_spikes_TVALID),
    .ack_in(regslice_both_s_axis_spikes_V_dest_V_U_ack_in),
    .data_out(s_axis_spikes_TDEST_int_regslice),
    .vld_out(regslice_both_s_axis_spikes_V_dest_V_U_vld_out),
    .ack_out(s_axis_spikes_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_spikes_V_dest_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 32 ))
regslice_both_s_axis_data_V_data_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TDATA),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_data_V_U_ack_in),
    .data_out(s_axis_data_TDATA_int_regslice),
    .vld_out(s_axis_data_TVALID_int_regslice),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_data_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_s_axis_data_V_keep_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TKEEP),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_keep_V_U_ack_in),
    .data_out(s_axis_data_TKEEP_int_regslice),
    .vld_out(regslice_both_s_axis_data_V_keep_V_U_vld_out),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_keep_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_s_axis_data_V_strb_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TSTRB),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_strb_V_U_ack_in),
    .data_out(s_axis_data_TSTRB_int_regslice),
    .vld_out(regslice_both_s_axis_data_V_strb_V_U_vld_out),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_strb_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_data_V_user_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TUSER),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_user_V_U_ack_in),
    .data_out(s_axis_data_TUSER_int_regslice),
    .vld_out(regslice_both_s_axis_data_V_user_V_U_vld_out),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_user_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_data_V_last_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TLAST),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_last_V_U_ack_in),
    .data_out(s_axis_data_TLAST_int_regslice),
    .vld_out(regslice_both_s_axis_data_V_last_V_U_vld_out),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_last_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_data_V_id_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TID),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_id_V_U_ack_in),
    .data_out(s_axis_data_TID_int_regslice),
    .vld_out(regslice_both_s_axis_data_V_id_V_U_vld_out),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_id_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_data_V_dest_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_data_TDEST),
    .vld_in(s_axis_data_TVALID),
    .ack_in(regslice_both_s_axis_data_V_dest_V_U_ack_in),
    .data_out(s_axis_data_TDEST_int_regslice),
    .vld_out(regslice_both_s_axis_data_V_dest_V_U_vld_out),
    .ack_out(s_axis_data_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_data_V_dest_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 32 ))
regslice_both_s_axis_weights_V_data_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TDATA),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_data_V_U_ack_in),
    .data_out(s_axis_weights_TDATA_int_regslice),
    .vld_out(s_axis_weights_TVALID_int_regslice),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_data_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_s_axis_weights_V_keep_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TKEEP),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_keep_V_U_ack_in),
    .data_out(s_axis_weights_TKEEP_int_regslice),
    .vld_out(regslice_both_s_axis_weights_V_keep_V_U_vld_out),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_keep_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_s_axis_weights_V_strb_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TSTRB),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_strb_V_U_ack_in),
    .data_out(s_axis_weights_TSTRB_int_regslice),
    .vld_out(regslice_both_s_axis_weights_V_strb_V_U_vld_out),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_strb_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_weights_V_user_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TUSER),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_user_V_U_ack_in),
    .data_out(s_axis_weights_TUSER_int_regslice),
    .vld_out(regslice_both_s_axis_weights_V_user_V_U_vld_out),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_user_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_weights_V_last_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TLAST),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_last_V_U_ack_in),
    .data_out(s_axis_weights_TLAST_int_regslice),
    .vld_out(regslice_both_s_axis_weights_V_last_V_U_vld_out),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_last_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_weights_V_id_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TID),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_id_V_U_ack_in),
    .data_out(s_axis_weights_TID_int_regslice),
    .vld_out(regslice_both_s_axis_weights_V_id_V_U_vld_out),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_id_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_s_axis_weights_V_dest_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(s_axis_weights_TDEST),
    .vld_in(s_axis_weights_TVALID),
    .ack_in(regslice_both_s_axis_weights_V_dest_V_U_ack_in),
    .data_out(s_axis_weights_TDEST_int_regslice),
    .vld_out(regslice_both_s_axis_weights_V_dest_V_U_vld_out),
    .ack_out(s_axis_weights_TREADY_int_regslice),
    .apdone_blk(regslice_both_s_axis_weights_V_dest_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 32 ))
regslice_both_m_axis_spikes_V_data_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(m_axis_spikes_TDATA_int_regslice),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(m_axis_spikes_TREADY_int_regslice),
    .data_out(m_axis_spikes_TDATA),
    .vld_out(regslice_both_m_axis_spikes_V_data_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_data_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_m_axis_spikes_V_keep_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(4'd15),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_spikes_V_keep_V_U_ack_in_dummy),
    .data_out(m_axis_spikes_TKEEP),
    .vld_out(regslice_both_m_axis_spikes_V_keep_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_keep_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_m_axis_spikes_V_strb_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(4'd15),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_spikes_V_strb_V_U_ack_in_dummy),
    .data_out(m_axis_spikes_TSTRB),
    .vld_out(regslice_both_m_axis_spikes_V_strb_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_strb_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_spikes_V_user_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_spikes_V_user_V_U_ack_in_dummy),
    .data_out(m_axis_spikes_TUSER),
    .vld_out(regslice_both_m_axis_spikes_V_user_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_user_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_spikes_V_last_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd1),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_spikes_V_last_V_U_ack_in_dummy),
    .data_out(m_axis_spikes_TLAST),
    .vld_out(regslice_both_m_axis_spikes_V_last_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_last_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_spikes_V_id_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_spikes_V_id_V_U_ack_in_dummy),
    .data_out(m_axis_spikes_TID),
    .vld_out(regslice_both_m_axis_spikes_V_id_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_id_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_spikes_V_dest_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_spikes_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_spikes_V_dest_V_U_ack_in_dummy),
    .data_out(m_axis_spikes_TDEST),
    .vld_out(regslice_both_m_axis_spikes_V_dest_V_U_vld_out),
    .ack_out(m_axis_spikes_TREADY),
    .apdone_blk(regslice_both_m_axis_spikes_V_dest_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 32 ))
regslice_both_m_axis_weights_V_data_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(m_axis_weights_TDATA_int_regslice),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(m_axis_weights_TREADY_int_regslice),
    .data_out(m_axis_weights_TDATA),
    .vld_out(regslice_both_m_axis_weights_V_data_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_data_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_m_axis_weights_V_keep_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(4'd15),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_weights_V_keep_V_U_ack_in_dummy),
    .data_out(m_axis_weights_TKEEP),
    .vld_out(regslice_both_m_axis_weights_V_keep_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_keep_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 4 ))
regslice_both_m_axis_weights_V_strb_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(4'd15),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_weights_V_strb_V_U_ack_in_dummy),
    .data_out(m_axis_weights_TSTRB),
    .vld_out(regslice_both_m_axis_weights_V_strb_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_strb_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_weights_V_user_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_weights_V_user_V_U_ack_in_dummy),
    .data_out(m_axis_weights_TUSER),
    .vld_out(regslice_both_m_axis_weights_V_user_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_user_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_weights_V_last_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_weights_V_last_V_U_ack_in_dummy),
    .data_out(m_axis_weights_TLAST),
    .vld_out(regslice_both_m_axis_weights_V_last_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_last_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_weights_V_id_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_weights_V_id_V_U_ack_in_dummy),
    .data_out(m_axis_weights_TID),
    .vld_out(regslice_both_m_axis_weights_V_id_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_id_V_U_apdone_blk)
);

snn_top_hls_regslice_both #(
    .DataWidth( 1 ))
regslice_both_m_axis_weights_V_dest_V_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst_n_inv),
    .data_in(1'd0),
    .vld_in(m_axis_weights_TVALID_int_regslice),
    .ack_in(regslice_both_m_axis_weights_V_dest_V_U_ack_in_dummy),
    .data_out(m_axis_weights_TDEST),
    .vld_out(regslice_both_m_axis_weights_V_dest_V_U_vld_out),
    .ack_out(m_axis_weights_TREADY),
    .apdone_blk(regslice_both_m_axis_weights_V_dest_V_U_apdone_blk)
);

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        ap_CS_fsm <= ap_ST_fsm_state1;
    end else begin
        ap_CS_fsm <= ap_NS_fsm;
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_apply_rstdp_reward_fu_1200_ap_start_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state17)) begin
            grp_apply_rstdp_reward_fu_1200_ap_start_reg <= 1'b1;
        end else if ((grp_apply_rstdp_reward_fu_1200_ap_ready == 1'b1)) begin
            grp_apply_rstdp_reward_fu_1200_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_decay_eligibility_traces_fu_1218_ap_start_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state19)) begin
            grp_decay_eligibility_traces_fu_1218_ap_start_reg <= 1'b1;
        end else if ((grp_decay_eligibility_traces_fu_1218_ap_ready == 1'b1)) begin
            grp_decay_eligibility_traces_fu_1218_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_encoder_reset_temporal_state_fu_1012_ap_start_reg <= 1'b0;
    end else begin
        if (((1'b1 == ap_CS_fsm_state5) | ((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1)))) begin
            grp_encoder_reset_temporal_state_fu_1012_ap_start_reg <= 1'b1;
        end else if ((grp_encoder_reset_temporal_state_fu_1012_ap_ready == 1'b1)) begin
            grp_encoder_reset_temporal_state_fu_1012_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_process_post_spike_aer_fu_1172_ap_start_reg <= 1'b0;
    end else begin
        if (((stdp_active_reg_2146 == 1'd1) & (m_axis_spikes_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state14))) begin
            grp_process_post_spike_aer_fu_1172_ap_start_reg <= 1'b1;
        end else if ((grp_process_post_spike_aer_fu_1172_ap_ready == 1'b1)) begin
            grp_process_post_spike_aer_fu_1172_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_process_pre_spike_aer_fu_1144_ap_start_reg <= 1'b0;
    end else begin
        if (((stdp_active_reg_2146 == 1'd1) & (1'b1 == ap_CS_fsm_state11))) begin
            grp_process_pre_spike_aer_fu_1144_ap_start_reg <= 1'b1;
        end else if ((grp_process_pre_spike_aer_fu_1144_ap_ready == 1'b1)) begin
            grp_process_pre_spike_aer_fu_1144_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_run_encoder_once_fu_1096_ap_start_reg <= 1'b0;
    end else begin
        if (((grp_load_fu_1230_p1 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'b1 == ap_CS_fsm_state8) & (icmp_ln814_fu_1648_p2 == 1'd0))) begin
            grp_run_encoder_once_fu_1096_ap_start_reg <= 1'b1;
        end else if ((grp_run_encoder_once_fu_1096_ap_ready == 1'b1)) begin
            grp_run_encoder_once_fu_1096_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start_reg <= 1'b0;
    end else begin
        if (((initialized_load_reg_2168 == 1'd0) & (1'b1 == ap_CS_fsm_state2) & (1'b0 == ap_block_state2_on_subcall_done))) begin
            grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start_reg <= 1'b1;
        end else if ((grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_ready == 1'b1)) begin
            grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state5)) begin
            grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start_reg <= 1'b1;
        end else if ((grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_ready == 1'b1)) begin
            grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start_reg <= 1'b0;
    end else begin
        if (((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
            grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start_reg <= 1'b1;
        end else if ((grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_ready == 1'b1)) begin
            grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start_reg <= 1'b0;
    end else begin
        if (((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
            grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start_reg <= 1'b1;
        end else if ((grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_ready == 1'b1)) begin
            grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start_reg <= 1'b0;
    end else begin
        if (((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
            grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start_reg <= 1'b1;
        end else if ((grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_ready == 1'b1)) begin
            grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start_reg <= 1'b0;
    end else begin
        if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
            grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start_reg <= 1'b1;
        end else if ((grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_ready == 1'b1)) begin
            grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start_reg <= 1'b0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        leak_rate_out_preg <= 16'd0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state4)) begin
            leak_rate_out_preg <= leak_rate_reg_2163;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        snn_enable_preg <= 1'd0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state4)) begin
            snn_enable_preg <= enable_reg_2099;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        snn_reset_preg <= 1'd0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state4)) begin
            snn_reset_preg <= reset_reg_2105;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        spike_in_neuron_id_preg <= 8'd0;
    end else begin
        if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
            spike_in_neuron_id_preg <= p_phi15_fu_444;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        spike_in_valid_preg <= 1'd0;
    end else begin
        if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
            spike_in_valid_preg <= p_phi16_fu_440;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        spike_in_weight_preg <= 8'd0;
    end else begin
        if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
            spike_in_weight_preg <= p_phi_fu_448;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        spike_out_ready_preg <= 1'd0;
    end else begin
        if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
            spike_out_ready_preg <= p_phi17_fu_436;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst_n_inv == 1'b1) begin
        threshold_out_preg <= 16'd0;
    end else begin
        if ((1'b1 == ap_CS_fsm_state4)) begin
            threshold_out_preg <= threshold_reg_2158;
        end
    end
end

always @ (posedge ap_clk) begin
    if ((((1'd1 == and_ln803_fu_1575_p2) & (1'b1 == ap_CS_fsm_state7)) | ((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1)))) begin
        checkpoint_col <= 8'd0;
    end else if (((tmp_6_nbwritereq_fu_753_p9 == 1'd1) & (or_ln895_reg_2284 == 1'd1) & (1'b1 == ap_CS_fsm_state20) & (1'b0 == ap_block_state20_on_subcall_done))) begin
        checkpoint_col <= add_ln909_fu_1912_p2;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state7)) begin
        empty_59_fu_456 <= learning_params_rstdp_enable_reg_2047;
    end else if (((or_ln889_reg_2288 == 1'd1) & (1'b1 == ap_CS_fsm_state16))) begin
        empty_59_fu_456 <= and_ln889_1_fu_1873_p2;
    end else if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20) & (1'b0 == ap_block_state20_on_subcall_done))) begin
        empty_59_fu_456 <= 1'd1;
    end
end

always @ (posedge ap_clk) begin
    if ((((1'b1 == ap_CS_fsm_state10) & (1'b0 == ap_block_state10) & (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd0)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd0) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0)))) | ((1'b1 == ap_CS_fsm_state9) & (1'd0 == and_ln826_reg_2275) & (1'b0 == ap_block_state9_on_subcall_done)))) begin
        empty_61_reg_967 <= 8'd0;
    end else if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & (((tmp_s_reg_2310 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((tmp_1_reg_2314 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        empty_61_reg_967 <= weight_reg_2334;
    end
end

always @ (posedge ap_clk) begin
    if ((((1'b1 == ap_CS_fsm_state10) & (1'b0 == ap_block_state10) & (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd0)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd0) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0)))) | ((1'b1 == ap_CS_fsm_state9) & (1'd0 == and_ln826_reg_2275) & (1'b0 == ap_block_state9_on_subcall_done)))) begin
        empty_62_reg_982 <= 8'd0;
    end else if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & (((tmp_s_reg_2310 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((tmp_1_reg_2314 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        empty_62_reg_982 <= trunc_ln846_reg_2328;
    end
end

always @ (posedge ap_clk) begin
    if ((((1'b1 == ap_CS_fsm_state10) & (1'b0 == ap_block_state10) & (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd0)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd0) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0)))) | ((1'b1 == ap_CS_fsm_state9) & (1'd0 == and_ln826_reg_2275) & (1'b0 == ap_block_state9_on_subcall_done)))) begin
        empty_63_reg_997 <= 1'd0;
    end else if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & (((tmp_s_reg_2310 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((tmp_1_reg_2314 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        empty_63_reg_997 <= 1'd1;
    end
end

always @ (posedge ap_clk) begin
    if (((tmp_4_reg_2207 == 1'd1) & (encoder_frame_loaded_load_reg_2203 == 1'd0) & (encoder_enable_reg_2135 == 1'd1) & (1'b1 == ap_CS_fsm_state7))) begin
        encoder_frame_loaded <= 1'd1;
    end else if ((((grp_load_fu_1230_p1 == 1'd1) & (1'b1 == ap_CS_fsm_state8) & (icmp_ln814_fu_1648_p2 == 1'd1)) | ((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1)))) begin
        encoder_frame_loaded <= 1'd0;
    end
end

always @ (posedge ap_clk) begin
    if ((((clear_counters_reg_2110 == 1'd1) & (1'b1 == ap_CS_fsm_state4)) | ((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1)))) begin
        encoder_spike_counter <= 32'd0;
    end else if (((grp_run_encoder_once_fu_1096_encoder_spike_counter_o_ap_vld == 1'b1) & (1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        encoder_spike_counter <= grp_run_encoder_once_fu_1096_encoder_spike_counter_o;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_state10) & (1'b0 == ap_block_state10))) begin
        if (((encoder_enable_reg_2135 == 1'd1) & (tmp_s_nbreadreq_fu_652_p3 == 1'd1))) begin
            in_pkt_data_2_reg_958 <= enc_word_data_fu_1699_p1;
        end else if ((1'b1 == ap_condition_422)) begin
            in_pkt_data_2_reg_958 <= trunc_ln827_fu_1695_p1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((or_ln711_fu_1456_p2 == 1'd0) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
        last_mode_loc_0_reg_947 <= last_mode;
    end else if ((~((1'b1 == ap_block_state3_on_subcall_done) | (1'b1 == ap_block_state3)) & (or_ln711_reg_2175 == 1'd1) & (1'b1 == ap_CS_fsm_state3))) begin
        last_mode_loc_0_reg_947 <= 2'd0;
    end
end

always @ (posedge ap_clk) begin
    if (((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
        latency_window_counter <= 16'd0;
    end else if (((grp_run_encoder_once_fu_1096_latency_window_counter_o_ap_vld == 1'b1) & (1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        latency_window_counter <= grp_run_encoder_once_fu_1096_latency_window_counter_o;
    end
end

always @ (posedge ap_clk) begin
    if ((((clear_counters_reg_2110 == 1'd1) & (1'b1 == ap_CS_fsm_state4)) | ((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1)))) begin
        spike_counter <= 32'd0;
    end else if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & (((tmp_s_reg_2310 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((tmp_1_reg_2314 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        spike_counter <= add_ln858_fu_1788_p2;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state7)) begin
        t_fu_452 <= 16'd0;
    end else if (((1'b1 == ap_CS_fsm_state22) & (1'b0 == ap_block_state22))) begin
        t_fu_452 <= t_2_reg_2295;
    end
end

always @ (posedge ap_clk) begin
    if (((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
        timestamp <= 32'd0;
    end else if (((enable_reg_2099 == 1'd1) & (1'b1 == ap_CS_fsm_state22) & (1'b0 == ap_block_state22))) begin
        timestamp <= add_ln920_fu_1945_p2;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state7)) begin
        and_ln826_reg_2275 <= and_ln826_fu_1607_p2;
        or_ln889_reg_2288 <= or_ln889_fu_1630_p2;
        or_ln895_reg_2284 <= or_ln895_fu_1621_p2;
        p_ZL16post_eligibility_0_addr_reg_2263 <= zext_ln548_fu_1601_p1;
        p_ZL16post_eligibility_1_addr_reg_2269 <= zext_ln548_fu_1601_p1;
        trunc_ln548_reg_2258 <= trunc_ln548_fu_1589_p1;
        xor_ln889_reg_2279 <= xor_ln889_fu_1615_p2;
        zext_ln866_reg_2253[7 : 0] <= zext_ln866_fu_1586_p1[7 : 0];
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state1)) begin
        apply_reward_reg_2119 <= ctrl_reg[32'd5];
        checkpoint_mode_reg_2140 <= checkpoint_mode_fu_1394_p2;
        clear_counters_reg_2110 <= ctrl_reg[32'd2];
        enable_reg_2099 <= enable_fu_1330_p1;
        encoder_config_baseline_reg_2064 <= {{encoder_config[23:16]}};
        encoder_config_default_weight_reg_2094 <= {{encoder_config[135:128]}};
        encoder_config_delta_decay_reg_2084 <= {{encoder_config[111:96]}};
        encoder_config_delta_threshold_reg_2079 <= {{encoder_config[95:80]}};
        encoder_config_encoding_type_reg_2054 <= encoder_config_encoding_type_fu_1262_p1;
        encoder_config_latency_window_reg_2074 <= {{encoder_config[79:64]}};
        encoder_config_num_channels_reg_2089 <= {{encoder_config[127:112]}};
        encoder_config_rate_scale_reg_2069 <= {{encoder_config[63:48]}};
        encoder_config_two_neuron_enable_reg_2059 <= encoder_config[144'd8];
        encoder_enable_reg_2135 <= mode_reg[32'd8];
        initialized_load_reg_2168 <= initialized;
        leak_rate_reg_2163 <= {{config_reg[31:16]}};
        learning_params_rstdp_enable_reg_2047 <= learning_params[144'd96];
        op_mode_reg_2128 <= op_mode_fu_1382_p1;
        or_ln711_reg_2175 <= or_ln711_fu_1456_p2;
        reset_reg_2105 <= ctrl_reg[32'd1];
        reward_signal_read_reg_2029 <= reward_signal;
        snn_busy_read_reg_1997 <= snn_busy;
        snn_ready_read_reg_2002 <= snn_ready;
        spike_in_ready_read_reg_2024 <= spike_in_ready;
        spike_out_neuron_id_read_reg_2012 <= spike_out_neuron_id;
        spike_out_valid_read_reg_2020 <= spike_out_valid;
        spike_out_weight_read_reg_2007 <= spike_out_weight;
        stdp_active_reg_2146 <= stdp_active_fu_1406_p2;
        threshold_reg_2158 <= threshold_fu_1430_p1;
        time_steps_1_reg_2152 <= time_steps_1_fu_1422_p3;
        weight_load_mode_reg_2124 <= ctrl_reg[32'd6];
        weight_read_mode_reg_2114 <= ctrl_reg[32'd4];
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state20)) begin
        checkpoint_col_load_reg_2399 <= checkpoint_col;
        tmp_6_reg_2395 <= m_axis_weights_TREADY_int_regslice;
        trunc_ln900_reg_2404 <= trunc_ln900_fu_1892_p1;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state8)) begin
        encoder_frame_loaded_load_1_reg_2300 <= encoder_frame_loaded;
        t_2_reg_2295 <= t_2_fu_1653_p2;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        encoder_frame_loaded_load_reg_2203 <= encoder_frame_loaded;
        tmp_4_reg_2207 <= tmp_4_nbreadreq_fu_604_p9;
    end
end

always @ (posedge ap_clk) begin
    if ((~((1'b1 == ap_block_state3_on_subcall_done) | (1'b1 == ap_block_state3)) & (or_ln711_reg_2175 == 1'd1) & (initialized_load_reg_2168 == 1'd0) & (1'b1 == ap_CS_fsm_state3))) begin
        initialized <= 1'd1;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
        last_mode <= op_mode_reg_2128;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state3)) begin
        p_ZL13weight_memory_0_addr_1_reg_2193 <= zext_ln767_fu_1546_p1;
        p_ZL13weight_memory_1_addr_1_reg_2198 <= zext_ln767_fu_1546_p1;
        tmp_17_reg_2189 <= s_axis_weights_TDATA_int_regslice[32'd8];
        tmp_reg_2179 <= tmp_nbreadreq_fu_538_p9;
        weight_val_reg_2183 <= {{s_axis_weights_TDATA_int_regslice[23:16]}};
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state11)) begin
        p_ZL15pre_eligibility_0_addr_reg_2349 <= zext_ln541_fu_1737_p1;
        p_ZL15pre_eligibility_1_addr_reg_2355 <= zext_ln541_fu_1737_p1;
        trunc_ln541_reg_2344 <= trunc_ln541_fu_1723_p1;
        trunc_ln846_reg_2328 <= trunc_ln846_fu_1703_p1;
        trunc_ln854_reg_2339 <= trunc_ln854_fu_1718_p1;
        weight_reg_2334 <= {{in_pkt_data_2_reg_958[17:10]}};
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_state22) & (1'b0 == ap_block_state22))) begin
        p_phi15_fu_444 <= empty_62_reg_982;
        p_phi_fu_448 <= empty_61_reg_967;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13))) begin
        p_phi16_fu_440 <= ap_phi_mux_empty_63_phi_fu_1001_p6;
        p_phi17_fu_436 <= m_axis_spikes_TREADY_int_regslice;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_state8) | (1'b1 == ap_CS_fsm_state5) | (1'b1 == ap_CS_fsm_state13))) begin
        reg_1248 <= timestamp;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        tmp_18_reg_2361 <= {{new_elig_fu_1754_p2[8:7]}};
        trunc_ln542_reg_2366 <= trunc_ln542_fu_1770_p1;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        tmp_19_reg_2385 <= {{new_elig_1_fu_1839_p2[8:7]}};
        trunc_ln549_reg_2390 <= trunc_ln549_fu_1855_p1;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state10)) begin
        tmp_1_reg_2314 <= tmp_1_nbreadreq_fu_659_p9;
        tmp_s_reg_2310 <= tmp_s_nbreadreq_fu_652_p3;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state13)) begin
        tmp_2_reg_2371 <= m_axis_spikes_TREADY_int_regslice;
    end
end

always @ (posedge ap_clk) begin
    if ((1'b1 == ap_CS_fsm_state14)) begin
        trunc_ln883_reg_2380 <= trunc_ln883_fu_1823_p1;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        EXP_DECAY_LUT_address0 = grp_process_post_spike_aer_fu_1172_EXP_DECAY_LUT_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        EXP_DECAY_LUT_address0 = grp_process_pre_spike_aer_fu_1144_EXP_DECAY_LUT_address0;
    end else begin
        EXP_DECAY_LUT_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        EXP_DECAY_LUT_ce0 = grp_process_post_spike_aer_fu_1172_EXP_DECAY_LUT_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        EXP_DECAY_LUT_ce0 = grp_process_pre_spike_aer_fu_1144_EXP_DECAY_LUT_ce0;
    end else begin
        EXP_DECAY_LUT_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_block_state10)) begin
        ap_ST_fsm_state10_blk = 1'b1;
    end else begin
        ap_ST_fsm_state10_blk = 1'b0;
    end
end

assign ap_ST_fsm_state11_blk = 1'b0;

always @ (*) begin
    if ((grp_process_pre_spike_aer_fu_1144_ap_done == 1'b0)) begin
        ap_ST_fsm_state12_blk = 1'b1;
    end else begin
        ap_ST_fsm_state12_blk = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_block_state13)) begin
        ap_ST_fsm_state13_blk = 1'b1;
    end else begin
        ap_ST_fsm_state13_blk = 1'b0;
    end
end

always @ (*) begin
    if ((m_axis_spikes_TREADY_int_regslice == 1'b0)) begin
        ap_ST_fsm_state14_blk = 1'b1;
    end else begin
        ap_ST_fsm_state14_blk = 1'b0;
    end
end

always @ (*) begin
    if ((grp_process_post_spike_aer_fu_1172_ap_done == 1'b0)) begin
        ap_ST_fsm_state15_blk = 1'b1;
    end else begin
        ap_ST_fsm_state15_blk = 1'b0;
    end
end

assign ap_ST_fsm_state16_blk = 1'b0;

assign ap_ST_fsm_state17_blk = 1'b0;

always @ (*) begin
    if ((grp_apply_rstdp_reward_fu_1200_ap_done == 1'b0)) begin
        ap_ST_fsm_state18_blk = 1'b1;
    end else begin
        ap_ST_fsm_state18_blk = 1'b0;
    end
end

assign ap_ST_fsm_state19_blk = 1'b0;

always @ (*) begin
    if ((ap_start == 1'b0)) begin
        ap_ST_fsm_state1_blk = 1'b1;
    end else begin
        ap_ST_fsm_state1_blk = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_block_state20_on_subcall_done)) begin
        ap_ST_fsm_state20_blk = 1'b1;
    end else begin
        ap_ST_fsm_state20_blk = 1'b0;
    end
end

always @ (*) begin
    if ((m_axis_weights_TREADY_int_regslice == 1'b0)) begin
        ap_ST_fsm_state21_blk = 1'b1;
    end else begin
        ap_ST_fsm_state21_blk = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_block_state22)) begin
        ap_ST_fsm_state22_blk = 1'b1;
    end else begin
        ap_ST_fsm_state22_blk = 1'b0;
    end
end

always @ (*) begin
    if ((grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_done == 1'b0)) begin
        ap_ST_fsm_state23_blk = 1'b1;
    end else begin
        ap_ST_fsm_state23_blk = 1'b0;
    end
end

assign ap_ST_fsm_state24_blk = 1'b0;

assign ap_ST_fsm_state25_blk = 1'b0;

assign ap_ST_fsm_state26_blk = 1'b0;

assign ap_ST_fsm_state27_blk = 1'b0;

assign ap_ST_fsm_state28_blk = 1'b0;

assign ap_ST_fsm_state29_blk = 1'b0;

always @ (*) begin
    if ((1'b1 == ap_block_state2_on_subcall_done)) begin
        ap_ST_fsm_state2_blk = 1'b1;
    end else begin
        ap_ST_fsm_state2_blk = 1'b0;
    end
end

assign ap_ST_fsm_state30_blk = 1'b0;

assign ap_ST_fsm_state31_blk = 1'b0;

assign ap_ST_fsm_state32_blk = 1'b0;

assign ap_ST_fsm_state33_blk = 1'b0;

assign ap_ST_fsm_state34_blk = 1'b0;

always @ (*) begin
    if ((1'b1 == ap_block_state35)) begin
        ap_ST_fsm_state35_blk = 1'b1;
    end else begin
        ap_ST_fsm_state35_blk = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_block_state3_on_subcall_done) | (1'b1 == ap_block_state3))) begin
        ap_ST_fsm_state3_blk = 1'b1;
    end else begin
        ap_ST_fsm_state3_blk = 1'b0;
    end
end

assign ap_ST_fsm_state4_blk = 1'b0;

assign ap_ST_fsm_state5_blk = 1'b0;

always @ (*) begin
    if ((1'b1 == ap_block_state6_on_subcall_done)) begin
        ap_ST_fsm_state6_blk = 1'b1;
    end else begin
        ap_ST_fsm_state6_blk = 1'b0;
    end
end

assign ap_ST_fsm_state7_blk = 1'b0;

assign ap_ST_fsm_state8_blk = 1'b0;

always @ (*) begin
    if ((1'b1 == ap_block_state9_on_subcall_done)) begin
        ap_ST_fsm_state9_blk = 1'b1;
    end else begin
        ap_ST_fsm_state9_blk = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state35) & (1'b0 == ap_block_state35))) begin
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
    if (((1'b1 == ap_CS_fsm_state13) & (((tmp_s_reg_2310 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((tmp_1_reg_2314 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        ap_phi_mux_empty_63_phi_fu_1001_p6 = 1'd1;
    end else begin
        ap_phi_mux_empty_63_phi_fu_1001_p6 = empty_63_reg_997;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state35) & (1'b0 == ap_block_state35))) begin
        ap_ready = 1'b1;
    end else begin
        ap_ready = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state10) & (ap_predicate_op339_read_state10 == 1'b1) & (1'b0 == ap_block_state10))) begin
        encoder_spikes_read = 1'b1;
    end else begin
        encoder_spikes_read = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        encoder_spikes_write = grp_run_encoder_once_fu_1096_encoder_spikes_write;
    end else begin
        encoder_spikes_write = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        grp_encoder_reset_temporal_state_fu_1012_now_val = reg_1248;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        grp_encoder_reset_temporal_state_fu_1012_now_val = 32'd0;
    end else begin
        grp_encoder_reset_temporal_state_fu_1012_now_val = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        leak_rate_out = leak_rate_reg_2163;
    end else begin
        leak_rate_out = leak_rate_out_preg;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state14) | ((grp_nbwritereq_fu_702_p9 == 1'd1) & (spike_out_valid_read_reg_2020 == 1'd1) & (1'b1 == ap_CS_fsm_state13)))) begin
        m_axis_spikes_TDATA_blk_n = m_axis_spikes_TREADY_int_regslice;
    end else begin
        m_axis_spikes_TDATA_blk_n = 1'b1;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state13) & (ap_predicate_op388_write_state13 == 1'b1) & (1'b0 == ap_block_state13))) begin
        m_axis_spikes_TVALID_int_regslice = 1'b1;
    end else begin
        m_axis_spikes_TVALID_int_regslice = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state21) | ((tmp_6_reg_2395 == 1'd1) & (or_ln895_reg_2284 == 1'd1) & (1'b1 == ap_CS_fsm_state22)))) begin
        m_axis_weights_TDATA_blk_n = m_axis_weights_TREADY_int_regslice;
    end else begin
        m_axis_weights_TDATA_blk_n = 1'b1;
    end
end

always @ (*) begin
    if (((m_axis_weights_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state21))) begin
        m_axis_weights_TVALID_int_regslice = 1'b1;
    end else begin
        m_axis_weights_TVALID_int_regslice = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL13encoder_frame_0_address0 = grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_0_address0 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_address0;
    end else begin
        p_ZL13encoder_frame_0_address0 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL13encoder_frame_0_ce0 = grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_0_ce0 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_ce0;
    end else begin
        p_ZL13encoder_frame_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_0_ce1 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_ce1;
    end else begin
        p_ZL13encoder_frame_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_0_we0 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_we0;
    end else begin
        p_ZL13encoder_frame_0_we0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_0_we1 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_0_we1;
    end else begin
        p_ZL13encoder_frame_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL13encoder_frame_1_address0 = grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_1_address0 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_address0;
    end else begin
        p_ZL13encoder_frame_1_address0 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL13encoder_frame_1_ce0 = grp_run_encoder_once_fu_1096_p_ZL13encoder_frame_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_1_ce0 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_ce0;
    end else begin
        p_ZL13encoder_frame_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_1_ce1 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_ce1;
    end else begin
        p_ZL13encoder_frame_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_1_we0 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_we0;
    end else begin
        p_ZL13encoder_frame_1_we0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        p_ZL13encoder_frame_1_we1 = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_p_ZL13encoder_frame_1_we1;
    end else begin
        p_ZL13encoder_frame_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_0_address0 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_0_address0 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_0_address0 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_0_address0 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_address0;
    end else begin
        p_ZL13weight_memory_0_address0 = zext_ln900_fu_1906_p1;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_0_address1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_0_address1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_0_address1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_0_address1 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_address1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_0_address1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_address1;
    end else begin
        p_ZL13weight_memory_0_address1 = p_ZL13weight_memory_0_addr_1_reg_2193;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_0_ce0 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_0_ce0 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_0_ce0 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_0_ce0 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_ce0;
    end else begin
        p_ZL13weight_memory_0_ce0 = p_ZL13weight_memory_0_ce0_local;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state20) & (1'b0 == ap_block_state20_on_subcall_done))) begin
        p_ZL13weight_memory_0_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_0_ce1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_0_ce1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_0_ce1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_0_ce1 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_0_ce1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_0_ce1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_ce1;
    end else begin
        p_ZL13weight_memory_0_ce1 = p_ZL13weight_memory_0_ce1_local;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        p_ZL13weight_memory_0_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_0_d1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_0_d1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_0_d1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_d1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_0_d1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_d1;
    end else begin
        p_ZL13weight_memory_0_d1 = weight_val_reg_2183;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_0_we1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_0_we1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_0_we1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_0_we1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_0_we1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_0_we1;
    end else begin
        p_ZL13weight_memory_0_we1 = (p_ZL13weight_memory_0_we1_out | 1'b0);
    end
end

always @ (*) begin
    if (((tmp_17_reg_2189 == 1'd0) & (tmp_reg_2179 == 1'd1) & (weight_load_mode_reg_2124 == 1'd1) & (1'b1 == ap_CS_fsm_state4))) begin
        p_ZL13weight_memory_0_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_1_address0 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_1_address0 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_1_address0 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_1_address0 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_address0;
    end else begin
        p_ZL13weight_memory_1_address0 = zext_ln900_fu_1906_p1;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_1_address1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_1_address1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_1_address1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_1_address1 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_address1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_1_address1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_address1;
    end else begin
        p_ZL13weight_memory_1_address1 = p_ZL13weight_memory_1_addr_1_reg_2198;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_1_ce0 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_1_ce0 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_1_ce0 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_1_ce0 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_ce0;
    end else begin
        p_ZL13weight_memory_1_ce0 = p_ZL13weight_memory_1_ce0_local;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state20) & (1'b0 == ap_block_state20_on_subcall_done))) begin
        p_ZL13weight_memory_1_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_1_ce1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_1_ce1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_1_ce1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state23)) begin
        p_ZL13weight_memory_1_ce1 = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_p_ZL13weight_memory_1_ce1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_1_ce1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_ce1;
    end else begin
        p_ZL13weight_memory_1_ce1 = p_ZL13weight_memory_1_ce1_local;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        p_ZL13weight_memory_1_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_1_d1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_1_d1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_1_d1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_d1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_1_d1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_d1;
    end else begin
        p_ZL13weight_memory_1_d1 = weight_val_reg_2183;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL13weight_memory_1_we1 = grp_apply_rstdp_reward_fu_1200_p_ZL13weight_memory_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state15)) begin
        p_ZL13weight_memory_1_we1 = grp_process_post_spike_aer_fu_1172_p_ZL13weight_memory_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        p_ZL13weight_memory_1_we1 = grp_process_pre_spike_aer_fu_1144_p_ZL13weight_memory_1_we1;
    end else if (((1'b1 == ap_CS_fsm_state3) & (ap_predicate_op229_call_state3 == 1'b1))) begin
        p_ZL13weight_memory_1_we1 = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_p_ZL13weight_memory_1_we1;
    end else begin
        p_ZL13weight_memory_1_we1 = (p_ZL13weight_memory_1_we1_out | 1'b0);
    end
end

always @ (*) begin
    if (((tmp_17_reg_2189 == 1'd1) & (tmp_reg_2179 == 1'd1) & (weight_load_mode_reg_2124 == 1'd1) & (1'b1 == ap_CS_fsm_state4))) begin
        p_ZL13weight_memory_1_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_0_address0 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL15pre_eligibility_0_address0 = grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_0_address0;
    end else begin
        p_ZL15pre_eligibility_0_address0 = zext_ln541_fu_1737_p1;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_0_address1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_0_address1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_address1;
    end else begin
        p_ZL15pre_eligibility_0_address1 = p_ZL15pre_eligibility_0_addr_reg_2349;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_0_ce0 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL15pre_eligibility_0_ce0 = grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_0_ce0;
    end else begin
        p_ZL15pre_eligibility_0_ce0 = p_ZL15pre_eligibility_0_ce0_local;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state11)) begin
        p_ZL15pre_eligibility_0_ce0_local = 1'b1;
    end else begin
        p_ZL15pre_eligibility_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_0_ce1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_0_ce1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_ce1;
    end else begin
        p_ZL15pre_eligibility_0_ce1 = p_ZL15pre_eligibility_0_ce1_local;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13))) begin
        p_ZL15pre_eligibility_0_ce1_local = 1'b1;
    end else begin
        p_ZL15pre_eligibility_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_0_d1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_0_d1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_d1;
    end else begin
        p_ZL15pre_eligibility_0_d1 = select_ln542_fu_1779_p3;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_0_we1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_0_we1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_0_we1;
    end else begin
        p_ZL15pre_eligibility_0_we1 = (p_ZL15pre_eligibility_0_we1_out | 1'b0);
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & (((trunc_ln541_reg_2344 == 1'd0) & (tmp_s_reg_2310 == 1'd1) & (stdp_active_reg_2146 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((trunc_ln541_reg_2344 == 1'd0) & (tmp_1_reg_2314 == 1'd1) & (stdp_active_reg_2146 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        p_ZL15pre_eligibility_0_we1_local = 1'b1;
    end else begin
        p_ZL15pre_eligibility_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_1_address0 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL15pre_eligibility_1_address0 = grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_1_address0;
    end else begin
        p_ZL15pre_eligibility_1_address0 = zext_ln541_fu_1737_p1;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_1_address1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_1_address1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_address1;
    end else begin
        p_ZL15pre_eligibility_1_address1 = p_ZL15pre_eligibility_1_addr_reg_2355;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_1_ce0 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL15pre_eligibility_1_ce0 = grp_apply_rstdp_reward_fu_1200_p_ZL15pre_eligibility_1_ce0;
    end else begin
        p_ZL15pre_eligibility_1_ce0 = p_ZL15pre_eligibility_1_ce0_local;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state11)) begin
        p_ZL15pre_eligibility_1_ce0_local = 1'b1;
    end else begin
        p_ZL15pre_eligibility_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_1_ce1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_1_ce1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_ce1;
    end else begin
        p_ZL15pre_eligibility_1_ce1 = p_ZL15pre_eligibility_1_ce1_local;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13))) begin
        p_ZL15pre_eligibility_1_ce1_local = 1'b1;
    end else begin
        p_ZL15pre_eligibility_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_1_d1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_1_d1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_d1;
    end else begin
        p_ZL15pre_eligibility_1_d1 = select_ln542_fu_1779_p3;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL15pre_eligibility_1_we1 = grp_decay_eligibility_traces_fu_1218_p_ZL15pre_eligibility_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL15pre_eligibility_1_we1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL15pre_eligibility_1_we1;
    end else begin
        p_ZL15pre_eligibility_1_we1 = (p_ZL15pre_eligibility_1_we1_out | 1'b0);
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & (((trunc_ln541_reg_2344 == 1'd1) & (tmp_s_reg_2310 == 1'd1) & (stdp_active_reg_2146 == 1'd1) & (encoder_enable_reg_2135 == 1'd1) & (1'd1 == and_ln826_reg_2275)) | ((trunc_ln541_reg_2344 == 1'd1) & (tmp_1_reg_2314 == 1'd1) & (stdp_active_reg_2146 == 1'd1) & (1'd1 == and_ln826_reg_2275))))) begin
        p_ZL15pre_eligibility_1_we1_local = 1'b1;
    end else begin
        p_ZL15pre_eligibility_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_0_address0 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL16post_eligibility_0_address0 = grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_0_address0;
    end else begin
        p_ZL16post_eligibility_0_address0 = p_ZL16post_eligibility_0_addr_reg_2263;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_0_address1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_0_address1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_address1;
    end else begin
        p_ZL16post_eligibility_0_address1 = p_ZL16post_eligibility_0_addr_reg_2263;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_0_ce0 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL16post_eligibility_0_ce0 = grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_0_ce0;
    end else begin
        p_ZL16post_eligibility_0_ce0 = p_ZL16post_eligibility_0_ce0_local;
    end
end

always @ (*) begin
    if (((m_axis_spikes_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state14))) begin
        p_ZL16post_eligibility_0_ce0_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_0_ce1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_0_ce1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_ce1;
    end else begin
        p_ZL16post_eligibility_0_ce1 = p_ZL16post_eligibility_0_ce1_local;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state16)) begin
        p_ZL16post_eligibility_0_ce1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_0_d1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_0_d1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_d1;
    end else begin
        p_ZL16post_eligibility_0_d1 = select_ln549_fu_1864_p3;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_0_we1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_0_we1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_0_we1;
    end else begin
        p_ZL16post_eligibility_0_we1 = (p_ZL16post_eligibility_0_we1_out | 1'b0);
    end
end

always @ (*) begin
    if (((tmp_2_reg_2371 == 1'd1) & (trunc_ln548_reg_2258 == 1'd0) & (stdp_active_reg_2146 == 1'd1) & (spike_out_valid_read_reg_2020 == 1'd1) & (1'b1 == ap_CS_fsm_state16))) begin
        p_ZL16post_eligibility_0_we1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_1_address0 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL16post_eligibility_1_address0 = grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_1_address0;
    end else begin
        p_ZL16post_eligibility_1_address0 = p_ZL16post_eligibility_1_addr_reg_2269;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_1_address1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_1_address1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_address1;
    end else begin
        p_ZL16post_eligibility_1_address1 = p_ZL16post_eligibility_1_addr_reg_2269;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_1_ce0 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state18)) begin
        p_ZL16post_eligibility_1_ce0 = grp_apply_rstdp_reward_fu_1200_p_ZL16post_eligibility_1_ce0;
    end else begin
        p_ZL16post_eligibility_1_ce0 = p_ZL16post_eligibility_1_ce0_local;
    end
end

always @ (*) begin
    if (((m_axis_spikes_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state14))) begin
        p_ZL16post_eligibility_1_ce0_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_1_ce1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_1_ce1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_ce1;
    end else begin
        p_ZL16post_eligibility_1_ce1 = p_ZL16post_eligibility_1_ce1_local;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state16)) begin
        p_ZL16post_eligibility_1_ce1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_1_d1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_1_d1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_d1;
    end else begin
        p_ZL16post_eligibility_1_d1 = select_ln549_fu_1864_p3;
    end
end

always @ (*) begin
    if (((or_ln889_reg_2288 == 1'd0) & (1'b1 == ap_CS_fsm_state20))) begin
        p_ZL16post_eligibility_1_we1 = grp_decay_eligibility_traces_fu_1218_p_ZL16post_eligibility_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL16post_eligibility_1_we1 = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_p_ZL16post_eligibility_1_we1;
    end else begin
        p_ZL16post_eligibility_1_we1 = (p_ZL16post_eligibility_1_we1_out | 1'b0);
    end
end

always @ (*) begin
    if (((tmp_2_reg_2371 == 1'd1) & (trunc_ln548_reg_2258 == 1'd1) & (stdp_active_reg_2146 == 1'd1) & (spike_out_valid_read_reg_2020 == 1'd1) & (1'b1 == ap_CS_fsm_state16))) begin
        p_ZL16post_eligibility_1_we1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_0_address1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_0_address1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_address1;
    end else begin
        p_ZL17encoder_phase_acc_0_address1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_0_ce0 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_ce0;
    end else begin
        p_ZL17encoder_phase_acc_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_0_ce1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_0_ce1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_ce1;
    end else begin
        p_ZL17encoder_phase_acc_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_0_d1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_0_d1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_d1;
    end else begin
        p_ZL17encoder_phase_acc_0_d1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_0_we1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_0_we1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_0_we1;
    end else begin
        p_ZL17encoder_phase_acc_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_1_address1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_1_address1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_address1;
    end else begin
        p_ZL17encoder_phase_acc_1_address1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_1_ce0 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_ce0;
    end else begin
        p_ZL17encoder_phase_acc_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_1_ce1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_1_ce1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_ce1;
    end else begin
        p_ZL17encoder_phase_acc_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_1_d1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_1_d1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_d1;
    end else begin
        p_ZL17encoder_phase_acc_1_d1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL17encoder_phase_acc_1_we1 = grp_run_encoder_once_fu_1096_p_ZL17encoder_phase_acc_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        p_ZL17encoder_phase_acc_1_we1 = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_p_ZL17encoder_phase_acc_1_we1;
    end else begin
        p_ZL17encoder_phase_acc_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_0_address1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_address1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_0_address1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_address1;
    end else begin
        p_ZL22encoder_temporal_fired_0_address1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_0_ce0 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_ce0;
    end else begin
        p_ZL22encoder_temporal_fired_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_0_ce1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_ce1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_0_ce1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_ce1;
    end else begin
        p_ZL22encoder_temporal_fired_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_0_d1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_d1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_0_d1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_d1;
    end else begin
        p_ZL22encoder_temporal_fired_0_d1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_0_we1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_0_we1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_0_we1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_0_we1;
    end else begin
        p_ZL22encoder_temporal_fired_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_1_address1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_address1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_1_address1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_address1;
    end else begin
        p_ZL22encoder_temporal_fired_1_address1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_1_ce0 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_ce0;
    end else begin
        p_ZL22encoder_temporal_fired_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_1_ce1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_ce1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_1_ce1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_ce1;
    end else begin
        p_ZL22encoder_temporal_fired_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_1_d1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_d1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_1_d1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_d1;
    end else begin
        p_ZL22encoder_temporal_fired_1_d1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_fired_1_we1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_fired_1_we1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_fired_1_we1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_fired_1_we1;
    end else begin
        p_ZL22encoder_temporal_fired_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_0_address1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_address1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_0_address1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_address1;
    end else begin
        p_ZL22encoder_temporal_start_0_address1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_0_ce0 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_ce0;
    end else begin
        p_ZL22encoder_temporal_start_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_0_ce1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_ce1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_0_ce1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_ce1;
    end else begin
        p_ZL22encoder_temporal_start_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_0_d1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_d1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_0_d1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_d1;
    end else begin
        p_ZL22encoder_temporal_start_0_d1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_0_we1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_0_we1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_0_we1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_0_we1;
    end else begin
        p_ZL22encoder_temporal_start_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_1_address1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_address1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_1_address1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_address1;
    end else begin
        p_ZL22encoder_temporal_start_1_address1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_1_ce0 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_ce0;
    end else begin
        p_ZL22encoder_temporal_start_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_1_ce1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_ce1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_1_ce1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_ce1;
    end else begin
        p_ZL22encoder_temporal_start_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_1_d1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_d1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_1_d1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_d1;
    end else begin
        p_ZL22encoder_temporal_start_1_d1 = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state9) & (ap_predicate_op327_call_state9 == 1'b1))) begin
        p_ZL22encoder_temporal_start_1_we1 = grp_run_encoder_once_fu_1096_p_ZL22encoder_temporal_start_1_we1;
    end else if (((1'b1 == ap_CS_fsm_state6) | (1'b1 == ap_CS_fsm_state2))) begin
        p_ZL22encoder_temporal_start_1_we1 = grp_encoder_reset_temporal_state_fu_1012_p_ZL22encoder_temporal_start_1_we1;
    end else begin
        p_ZL22encoder_temporal_start_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_0_address0 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_last_spike_time_0_address0 = grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_0_address0;
    end else begin
        post_traces_last_spike_time_0_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_0_address1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_0_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_address1;
    end else begin
        post_traces_last_spike_time_0_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_0_ce0 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_last_spike_time_0_ce0 = grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_0_ce0;
    end else begin
        post_traces_last_spike_time_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_0_ce1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_0_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_ce1;
    end else begin
        post_traces_last_spike_time_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_0_d1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_0_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_d1;
    end else begin
        post_traces_last_spike_time_0_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_0_we1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_0_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_0_we1;
    end else begin
        post_traces_last_spike_time_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_1_address0 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_last_spike_time_1_address0 = grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_1_address0;
    end else begin
        post_traces_last_spike_time_1_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_1_address1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_1_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_address1;
    end else begin
        post_traces_last_spike_time_1_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_1_ce0 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_last_spike_time_1_ce0 = grp_process_pre_spike_aer_fu_1144_post_traces_last_spike_time_1_ce0;
    end else begin
        post_traces_last_spike_time_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_1_ce1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_1_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_ce1;
    end else begin
        post_traces_last_spike_time_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_1_d1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_1_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_d1;
    end else begin
        post_traces_last_spike_time_1_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_last_spike_time_1_we1 = grp_process_post_spike_aer_fu_1172_post_traces_last_spike_time_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_last_spike_time_1_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_last_spike_time_1_we1;
    end else begin
        post_traces_last_spike_time_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_0_address0 = grp_process_post_spike_aer_fu_1172_post_traces_trace_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_trace_0_address0 = grp_process_pre_spike_aer_fu_1144_post_traces_trace_0_address0;
    end else begin
        post_traces_trace_0_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_0_address1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_0_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_address1;
    end else begin
        post_traces_trace_0_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_0_ce0 = grp_process_post_spike_aer_fu_1172_post_traces_trace_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_trace_0_ce0 = grp_process_pre_spike_aer_fu_1144_post_traces_trace_0_ce0;
    end else begin
        post_traces_trace_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_0_ce1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_0_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_ce1;
    end else begin
        post_traces_trace_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_0_d1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_0_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_d1;
    end else begin
        post_traces_trace_0_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_0_we1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_0_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_0_we1;
    end else begin
        post_traces_trace_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_1_address0 = grp_process_post_spike_aer_fu_1172_post_traces_trace_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_trace_1_address0 = grp_process_pre_spike_aer_fu_1144_post_traces_trace_1_address0;
    end else begin
        post_traces_trace_1_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_1_address1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_1_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_address1;
    end else begin
        post_traces_trace_1_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_1_ce0 = grp_process_post_spike_aer_fu_1172_post_traces_trace_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        post_traces_trace_1_ce0 = grp_process_pre_spike_aer_fu_1144_post_traces_trace_1_ce0;
    end else begin
        post_traces_trace_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_1_ce1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_1_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_ce1;
    end else begin
        post_traces_trace_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_1_d1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_1_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_d1;
    end else begin
        post_traces_trace_1_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        post_traces_trace_1_we1 = grp_process_post_spike_aer_fu_1172_post_traces_trace_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        post_traces_trace_1_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_post_traces_trace_1_we1;
    end else begin
        post_traces_trace_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_last_spike_time_0_address0 = grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_0_address0 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_address0;
    end else begin
        pre_traces_last_spike_time_0_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_0_address1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_0_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_address1;
    end else begin
        pre_traces_last_spike_time_0_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_last_spike_time_0_ce0 = grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_0_ce0 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_ce0;
    end else begin
        pre_traces_last_spike_time_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_0_ce1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_0_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_ce1;
    end else begin
        pre_traces_last_spike_time_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_0_d1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_0_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_d1;
    end else begin
        pre_traces_last_spike_time_0_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_0_we1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_0_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_0_we1;
    end else begin
        pre_traces_last_spike_time_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_last_spike_time_1_address0 = grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_1_address0 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_address0;
    end else begin
        pre_traces_last_spike_time_1_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_1_address1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_1_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_address1;
    end else begin
        pre_traces_last_spike_time_1_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_last_spike_time_1_ce0 = grp_process_post_spike_aer_fu_1172_pre_traces_last_spike_time_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_1_ce0 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_ce0;
    end else begin
        pre_traces_last_spike_time_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_1_ce1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_1_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_ce1;
    end else begin
        pre_traces_last_spike_time_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_1_d1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_1_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_d1;
    end else begin
        pre_traces_last_spike_time_1_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_last_spike_time_1_we1 = grp_process_pre_spike_aer_fu_1144_pre_traces_last_spike_time_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_last_spike_time_1_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_last_spike_time_1_we1;
    end else begin
        pre_traces_last_spike_time_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_trace_0_address0 = grp_process_post_spike_aer_fu_1172_pre_traces_trace_0_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_0_address0 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_address0;
    end else begin
        pre_traces_trace_0_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_0_address1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_0_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_address1;
    end else begin
        pre_traces_trace_0_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_trace_0_ce0 = grp_process_post_spike_aer_fu_1172_pre_traces_trace_0_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_0_ce0 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_ce0;
    end else begin
        pre_traces_trace_0_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_0_ce1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_0_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_ce1;
    end else begin
        pre_traces_trace_0_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_0_d1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_0_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_d1;
    end else begin
        pre_traces_trace_0_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_0_we1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_0_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_0_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_0_we1;
    end else begin
        pre_traces_trace_0_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_trace_1_address0 = grp_process_post_spike_aer_fu_1172_pre_traces_trace_1_address0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_1_address0 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_address0;
    end else begin
        pre_traces_trace_1_address0 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_1_address1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_address1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_1_address1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_address1;
    end else begin
        pre_traces_trace_1_address1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state15)) begin
        pre_traces_trace_1_ce0 = grp_process_post_spike_aer_fu_1172_pre_traces_trace_1_ce0;
    end else if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_1_ce0 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_ce0;
    end else begin
        pre_traces_trace_1_ce0 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_1_ce1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_ce1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_1_ce1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_ce1;
    end else begin
        pre_traces_trace_1_ce1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_1_d1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_d1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_1_d1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_d1;
    end else begin
        pre_traces_trace_1_d1 = 'bx;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state12)) begin
        pre_traces_trace_1_we1 = grp_process_pre_spike_aer_fu_1144_pre_traces_trace_1_we1;
    end else if ((1'b1 == ap_CS_fsm_state2)) begin
        pre_traces_trace_1_we1 = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_pre_traces_trace_1_we1;
    end else begin
        pre_traces_trace_1_we1 = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state6)) begin
        s_axis_data_TREADY_int_regslice = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_s_axis_data_TREADY;
    end else begin
        s_axis_data_TREADY_int_regslice = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state10) & (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd1)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd1) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0))))) begin
        s_axis_spikes_TDATA_blk_n = s_axis_spikes_TVALID_int_regslice;
    end else begin
        s_axis_spikes_TDATA_blk_n = 1'b1;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state10) & (ap_predicate_op335_read_state10 == 1'b1) & (1'b0 == ap_block_state10))) begin
        s_axis_spikes_TREADY_int_regslice = 1'b1;
    end else begin
        s_axis_spikes_TREADY_int_regslice = 1'b0;
    end
end

always @ (*) begin
    if (((tmp_nbreadreq_fu_538_p9 == 1'd1) & (weight_load_mode_reg_2124 == 1'd1) & (1'b1 == ap_CS_fsm_state3))) begin
        s_axis_weights_TDATA_blk_n = s_axis_weights_TVALID_int_regslice;
    end else begin
        s_axis_weights_TDATA_blk_n = 1'b1;
    end
end

always @ (*) begin
    if ((~((1'b1 == ap_block_state3_on_subcall_done) | (1'b1 == ap_block_state3)) & (1'b1 == ap_CS_fsm_state3) & (ap_predicate_op237_read_state3 == 1'b1))) begin
        s_axis_weights_TREADY_int_regslice = 1'b1;
    end else begin
        s_axis_weights_TREADY_int_regslice = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        snn_enable = enable_reg_2099;
    end else begin
        snn_enable = snn_enable_preg;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        snn_reset = reset_reg_2105;
    end else begin
        snn_reset = snn_reset_preg;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state24)) begin
        spike_count_reg_ap_vld = 1'b1;
    end else begin
        spike_count_reg_ap_vld = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
        spike_in_neuron_id = p_phi15_fu_444;
    end else begin
        spike_in_neuron_id = spike_in_neuron_id_preg;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
        spike_in_valid = p_phi16_fu_440;
    end else begin
        spike_in_valid = spike_in_valid_preg;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
        spike_in_weight = p_phi_fu_448;
    end else begin
        spike_in_weight = spike_in_weight_preg;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_1_fu_1659_p2 == 1'd0) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
        spike_out_ready = p_phi17_fu_436;
    end else begin
        spike_out_ready = spike_out_ready_preg;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state24)) begin
        status_reg_ap_vld = 1'b1;
    end else begin
        status_reg_ap_vld = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state4)) begin
        threshold_out = threshold_reg_2158;
    end else begin
        threshold_out = threshold_out_preg;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state24)) begin
        version_reg_ap_vld = 1'b1;
    end else begin
        version_reg_ap_vld = 1'b0;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_state24)) begin
        weight_sum_reg_ap_vld = 1'b1;
    end else begin
        weight_sum_reg_ap_vld = 1'b0;
    end
end

always @ (*) begin
    case (ap_CS_fsm)
        ap_ST_fsm_state1 : begin
            if (((or_ln711_fu_1456_p2 == 1'd0) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
                ap_NS_fsm = ap_ST_fsm_state3;
            end else if (((or_ln711_fu_1456_p2 == 1'd1) & (ap_start == 1'b1) & (1'b1 == ap_CS_fsm_state1))) begin
                ap_NS_fsm = ap_ST_fsm_state2;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state1;
            end
        end
        ap_ST_fsm_state2 : begin
            if (((1'b1 == ap_CS_fsm_state2) & (1'b0 == ap_block_state2_on_subcall_done))) begin
                ap_NS_fsm = ap_ST_fsm_state3;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state2;
            end
        end
        ap_ST_fsm_state3 : begin
            if ((~((1'b1 == ap_block_state3_on_subcall_done) | (1'b1 == ap_block_state3)) & (1'b1 == ap_CS_fsm_state3))) begin
                ap_NS_fsm = ap_ST_fsm_state4;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state3;
            end
        end
        ap_ST_fsm_state4 : begin
            if (((tmp_4_nbreadreq_fu_604_p9 == 1'd1) & (grp_load_fu_1230_p1 == 1'd0) & (encoder_enable_reg_2135 == 1'd1) & (1'b1 == ap_CS_fsm_state4))) begin
                ap_NS_fsm = ap_ST_fsm_state5;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state7;
            end
        end
        ap_ST_fsm_state5 : begin
            ap_NS_fsm = ap_ST_fsm_state6;
        end
        ap_ST_fsm_state6 : begin
            if (((1'b1 == ap_CS_fsm_state6) & (1'b0 == ap_block_state6_on_subcall_done))) begin
                ap_NS_fsm = ap_ST_fsm_state7;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state6;
            end
        end
        ap_ST_fsm_state7 : begin
            ap_NS_fsm = ap_ST_fsm_state8;
        end
        ap_ST_fsm_state8 : begin
            if (((1'b1 == ap_CS_fsm_state8) & (icmp_ln814_fu_1648_p2 == 1'd1))) begin
                ap_NS_fsm = ap_ST_fsm_state23;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state9;
            end
        end
        ap_ST_fsm_state9 : begin
            if (((1'd1 == and_ln826_reg_2275) & (1'b1 == ap_CS_fsm_state9) & (1'b0 == ap_block_state9_on_subcall_done))) begin
                ap_NS_fsm = ap_ST_fsm_state10;
            end else if (((1'b1 == ap_CS_fsm_state9) & (1'd0 == and_ln826_reg_2275) & (1'b0 == ap_block_state9_on_subcall_done))) begin
                ap_NS_fsm = ap_ST_fsm_state13;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state9;
            end
        end
        ap_ST_fsm_state10 : begin
            if (((1'b1 == ap_CS_fsm_state10) & (1'b0 == ap_block_state10) & ((tmp_1_nbreadreq_fu_659_p9 == 1'd1) | ((encoder_enable_reg_2135 == 1'd1) & (tmp_s_nbreadreq_fu_652_p3 == 1'd1))))) begin
                ap_NS_fsm = ap_ST_fsm_state11;
            end else if (((1'b1 == ap_CS_fsm_state10) & (1'b0 == ap_block_state10) & (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd0)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd0) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0))))) begin
                ap_NS_fsm = ap_ST_fsm_state13;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state10;
            end
        end
        ap_ST_fsm_state11 : begin
            if (((stdp_active_reg_2146 == 1'd0) & (1'b1 == ap_CS_fsm_state11))) begin
                ap_NS_fsm = ap_ST_fsm_state13;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state12;
            end
        end
        ap_ST_fsm_state12 : begin
            if (((grp_process_pre_spike_aer_fu_1144_ap_done == 1'b1) & (1'b1 == ap_CS_fsm_state12))) begin
                ap_NS_fsm = ap_ST_fsm_state13;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state12;
            end
        end
        ap_ST_fsm_state13 : begin
            if (((grp_nbwritereq_fu_702_p9 == 1'd1) & (spike_out_valid_read_reg_2020 == 1'd1) & (1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13))) begin
                ap_NS_fsm = ap_ST_fsm_state14;
            end else if (((1'b1 == ap_CS_fsm_state13) & (1'b0 == ap_block_state13) & ((grp_nbwritereq_fu_702_p9 == 1'd0) | (spike_out_valid_read_reg_2020 == 1'd0)))) begin
                ap_NS_fsm = ap_ST_fsm_state16;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state13;
            end
        end
        ap_ST_fsm_state14 : begin
            if (((stdp_active_reg_2146 == 1'd0) & (m_axis_spikes_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state14))) begin
                ap_NS_fsm = ap_ST_fsm_state16;
            end else if (((stdp_active_reg_2146 == 1'd1) & (m_axis_spikes_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state14))) begin
                ap_NS_fsm = ap_ST_fsm_state15;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state14;
            end
        end
        ap_ST_fsm_state15 : begin
            if (((grp_process_post_spike_aer_fu_1172_ap_done == 1'b1) & (1'b1 == ap_CS_fsm_state15))) begin
                ap_NS_fsm = ap_ST_fsm_state16;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state15;
            end
        end
        ap_ST_fsm_state16 : begin
            if (((or_ln889_reg_2288 == 1'd1) & (1'b1 == ap_CS_fsm_state16))) begin
                ap_NS_fsm = ap_ST_fsm_state20;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state17;
            end
        end
        ap_ST_fsm_state17 : begin
            ap_NS_fsm = ap_ST_fsm_state18;
        end
        ap_ST_fsm_state18 : begin
            if (((1'b1 == ap_CS_fsm_state18) & (grp_apply_rstdp_reward_fu_1200_ap_done == 1'b1))) begin
                ap_NS_fsm = ap_ST_fsm_state19;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state18;
            end
        end
        ap_ST_fsm_state19 : begin
            ap_NS_fsm = ap_ST_fsm_state20;
        end
        ap_ST_fsm_state20 : begin
            if (((tmp_6_nbwritereq_fu_753_p9 == 1'd1) & (or_ln895_reg_2284 == 1'd1) & (1'b1 == ap_CS_fsm_state20) & (1'b0 == ap_block_state20_on_subcall_done))) begin
                ap_NS_fsm = ap_ST_fsm_state21;
            end else if (((1'b1 == ap_CS_fsm_state20) & (1'b0 == ap_block_state20_on_subcall_done) & ((tmp_6_nbwritereq_fu_753_p9 == 1'd0) | (or_ln895_reg_2284 == 1'd0)))) begin
                ap_NS_fsm = ap_ST_fsm_state22;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state20;
            end
        end
        ap_ST_fsm_state21 : begin
            if (((m_axis_weights_TREADY_int_regslice == 1'b1) & (1'b1 == ap_CS_fsm_state21))) begin
                ap_NS_fsm = ap_ST_fsm_state22;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state21;
            end
        end
        ap_ST_fsm_state22 : begin
            if (((1'b1 == ap_CS_fsm_state22) & (1'b0 == ap_block_state22))) begin
                ap_NS_fsm = ap_ST_fsm_state8;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state22;
            end
        end
        ap_ST_fsm_state23 : begin
            if (((grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_done == 1'b1) & (1'b1 == ap_CS_fsm_state23))) begin
                ap_NS_fsm = ap_ST_fsm_state24;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state23;
            end
        end
        ap_ST_fsm_state24 : begin
            ap_NS_fsm = ap_ST_fsm_state25;
        end
        ap_ST_fsm_state25 : begin
            ap_NS_fsm = ap_ST_fsm_state26;
        end
        ap_ST_fsm_state26 : begin
            ap_NS_fsm = ap_ST_fsm_state27;
        end
        ap_ST_fsm_state27 : begin
            ap_NS_fsm = ap_ST_fsm_state28;
        end
        ap_ST_fsm_state28 : begin
            ap_NS_fsm = ap_ST_fsm_state29;
        end
        ap_ST_fsm_state29 : begin
            ap_NS_fsm = ap_ST_fsm_state30;
        end
        ap_ST_fsm_state30 : begin
            ap_NS_fsm = ap_ST_fsm_state31;
        end
        ap_ST_fsm_state31 : begin
            ap_NS_fsm = ap_ST_fsm_state32;
        end
        ap_ST_fsm_state32 : begin
            ap_NS_fsm = ap_ST_fsm_state33;
        end
        ap_ST_fsm_state33 : begin
            ap_NS_fsm = ap_ST_fsm_state34;
        end
        ap_ST_fsm_state34 : begin
            ap_NS_fsm = ap_ST_fsm_state35;
        end
        ap_ST_fsm_state35 : begin
            if (((1'b1 == ap_CS_fsm_state35) & (1'b0 == ap_block_state35))) begin
                ap_NS_fsm = ap_ST_fsm_state1;
            end else begin
                ap_NS_fsm = ap_ST_fsm_state35;
            end
        end
        default : begin
            ap_NS_fsm = 'bx;
        end
    endcase
end

assign add_ln858_fu_1788_p2 = (spike_counter + 32'd1);

assign add_ln909_fu_1912_p2 = (checkpoint_col + 8'd1);

assign add_ln920_fu_1945_p2 = (timestamp + 32'd1);

assign and_ln803_fu_1575_p2 = (icmp_ln803_fu_1570_p2 & checkpoint_mode_reg_2140);

assign and_ln826_fu_1607_p2 = (spike_in_ready_read_reg_2024 & enable_reg_2099);

assign and_ln889_1_fu_1873_p2 = (xor_ln889_reg_2279 & empty_59_fu_456);

assign and_ln889_fu_1611_p2 = (stdp_active_reg_2146 & apply_reward_reg_2119);

assign ap_CS_fsm_state1 = ap_CS_fsm[32'd0];

assign ap_CS_fsm_state10 = ap_CS_fsm[32'd9];

assign ap_CS_fsm_state11 = ap_CS_fsm[32'd10];

assign ap_CS_fsm_state12 = ap_CS_fsm[32'd11];

assign ap_CS_fsm_state13 = ap_CS_fsm[32'd12];

assign ap_CS_fsm_state14 = ap_CS_fsm[32'd13];

assign ap_CS_fsm_state15 = ap_CS_fsm[32'd14];

assign ap_CS_fsm_state16 = ap_CS_fsm[32'd15];

assign ap_CS_fsm_state17 = ap_CS_fsm[32'd16];

assign ap_CS_fsm_state18 = ap_CS_fsm[32'd17];

assign ap_CS_fsm_state19 = ap_CS_fsm[32'd18];

assign ap_CS_fsm_state2 = ap_CS_fsm[32'd1];

assign ap_CS_fsm_state20 = ap_CS_fsm[32'd19];

assign ap_CS_fsm_state21 = ap_CS_fsm[32'd20];

assign ap_CS_fsm_state22 = ap_CS_fsm[32'd21];

assign ap_CS_fsm_state23 = ap_CS_fsm[32'd22];

assign ap_CS_fsm_state24 = ap_CS_fsm[32'd23];

assign ap_CS_fsm_state3 = ap_CS_fsm[32'd2];

assign ap_CS_fsm_state35 = ap_CS_fsm[32'd34];

assign ap_CS_fsm_state4 = ap_CS_fsm[32'd3];

assign ap_CS_fsm_state5 = ap_CS_fsm[32'd4];

assign ap_CS_fsm_state6 = ap_CS_fsm[32'd5];

assign ap_CS_fsm_state7 = ap_CS_fsm[32'd6];

assign ap_CS_fsm_state8 = ap_CS_fsm[32'd7];

assign ap_CS_fsm_state9 = ap_CS_fsm[32'd8];

always @ (*) begin
    ap_block_state10 = (((s_axis_spikes_TVALID_int_regslice == 1'b0) & (ap_predicate_op335_read_state10 == 1'b1)) | ((ap_predicate_op339_read_state10 == 1'b1) & (encoder_spikes_empty_n == 1'b0)));
end

always @ (*) begin
    ap_block_state13 = ((m_axis_spikes_TREADY_int_regslice == 1'b0) & (ap_predicate_op388_write_state13 == 1'b1));
end

always @ (*) begin
    ap_block_state20_on_subcall_done = ((or_ln889_reg_2288 == 1'd0) & (grp_decay_eligibility_traces_fu_1218_ap_done == 1'b0));
end

always @ (*) begin
    ap_block_state22 = ((m_axis_weights_TREADY_int_regslice == 1'b0) & (ap_predicate_op442_write_state22 == 1'b1));
end

always @ (*) begin
    ap_block_state2_on_subcall_done = ((grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_done == 1'b0) | (grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_done == 1'b0) | (grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_done == 1'b0) | (grp_encoder_reset_temporal_state_fu_1012_ap_done == 1'b0));
end

always @ (*) begin
    ap_block_state3 = ((s_axis_weights_TVALID_int_regslice == 1'b0) & (ap_predicate_op237_read_state3 == 1'b1));
end

always @ (*) begin
    ap_block_state35 = ((regslice_both_m_axis_weights_V_data_V_U_apdone_blk == 1'b1) | (regslice_both_m_axis_spikes_V_data_V_U_apdone_blk == 1'b1));
end

always @ (*) begin
    ap_block_state3_on_subcall_done = ((grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_done == 1'b0) & (ap_predicate_op229_call_state3 == 1'b1));
end

always @ (*) begin
    ap_block_state6_on_subcall_done = ((grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_done == 1'b0) | (grp_encoder_reset_temporal_state_fu_1012_ap_done == 1'b0));
end

always @ (*) begin
    ap_block_state9_on_subcall_done = ((grp_run_encoder_once_fu_1096_ap_done == 1'b0) & (ap_predicate_op327_call_state9 == 1'b1));
end

always @ (*) begin
    ap_condition_422 = (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd1)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd1) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0)));
end

always @ (*) begin
    ap_predicate_op229_call_state3 = ((or_ln711_reg_2175 == 1'd1) & (initialized_load_reg_2168 == 1'd0));
end

always @ (*) begin
    ap_predicate_op237_read_state3 = ((tmp_nbreadreq_fu_538_p9 == 1'd1) & (weight_load_mode_reg_2124 == 1'd1));
end

always @ (*) begin
    ap_predicate_op327_call_state9 = ((encoder_frame_loaded_load_1_reg_2300 == 1'd1) & (encoder_enable_reg_2135 == 1'd1));
end

always @ (*) begin
    ap_predicate_op335_read_state10 = (((encoder_enable_reg_2135 == 1'd0) & (tmp_1_nbreadreq_fu_659_p9 == 1'd1)) | ((tmp_1_nbreadreq_fu_659_p9 == 1'd1) & (tmp_s_nbreadreq_fu_652_p3 == 1'd0)));
end

always @ (*) begin
    ap_predicate_op339_read_state10 = ((encoder_enable_reg_2135 == 1'd1) & (tmp_s_nbreadreq_fu_652_p3 == 1'd1));
end

always @ (*) begin
    ap_predicate_op388_write_state13 = ((grp_nbwritereq_fu_702_p9 == 1'd1) & (spike_out_valid_read_reg_2020 == 1'd1));
end

always @ (*) begin
    ap_predicate_op442_write_state22 = ((tmp_6_reg_2395 == 1'd1) & (or_ln895_reg_2284 == 1'd1));
end

always @ (*) begin
    ap_rst_n_inv = ~ap_rst_n;
end

assign checkpoint_mode_fu_1394_p2 = ((op_mode_fu_1382_p1 == 2'd2) ? 1'b1 : 1'b0);

assign enable_fu_1330_p1 = ctrl_reg[0:0];

assign enc_word_data_fu_1699_p1 = encoder_spikes_dout[17:0];

assign encoder_config_encoding_type_fu_1262_p1 = encoder_config[3:0];

assign grp_apply_rstdp_reward_fu_1200_ap_start = grp_apply_rstdp_reward_fu_1200_ap_start_reg;

assign grp_decay_eligibility_traces_fu_1218_ap_start = grp_decay_eligibility_traces_fu_1218_ap_start_reg;

assign grp_encoder_reset_temporal_state_fu_1012_ap_start = grp_encoder_reset_temporal_state_fu_1012_ap_start_reg;

assign grp_load_fu_1230_p1 = encoder_frame_loaded;

assign grp_nbwritereq_fu_702_p9 = m_axis_spikes_TREADY_int_regslice;

assign grp_process_post_spike_aer_fu_1172_ap_start = grp_process_post_spike_aer_fu_1172_ap_start_reg;

assign grp_process_pre_spike_aer_fu_1144_ap_start = grp_process_pre_spike_aer_fu_1144_ap_start_reg;

assign grp_run_encoder_once_fu_1096_ap_start = grp_run_encoder_once_fu_1096_ap_start_reg;

assign grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start = grp_snn_top_hls_Pipeline_INIT_WEIGHT_OUTER_INIT_WEIGHT_INNER_fu_1066_ap_start_reg;

assign grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start = grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1074_ap_start_reg;

assign grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start = grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1026_ap_start_reg;

assign grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start = grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1058_ap_start_reg;

assign grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start = grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1038_ap_start_reg;

assign grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start = grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_ap_start_reg;

assign icmp_ln542_fu_1774_p2 = ((tmp_18_reg_2361 == 2'd1) ? 1'b1 : 1'b0);

assign icmp_ln549_fu_1859_p2 = ((tmp_19_reg_2385 == 2'd1) ? 1'b1 : 1'b0);

assign icmp_ln703_fu_1412_p2 = ((time_steps_reg == 32'd0) ? 1'b1 : 1'b0);

assign icmp_ln803_fu_1570_p2 = ((op_mode_reg_2128 != last_mode_loc_0_reg_947) ? 1'b1 : 1'b0);

assign icmp_ln814_1_fu_1659_p2 = ((time_steps_1_reg_2152 == 16'd0) ? 1'b1 : 1'b0);

assign icmp_ln814_fu_1648_p2 = ((t_fu_452 == time_steps_1_reg_2152) ? 1'b1 : 1'b0);

assign learning_enable_fu_1350_p3 = ctrl_reg[32'd3];

assign lshr_ln4_fu_1524_p4 = {{s_axis_weights_TDATA_int_regslice[15:9]}};

assign lshr_ln5_fu_1592_p4 = {{spike_out_neuron_id_read_reg_2012[7:1]}};

assign lshr_ln6_fu_1727_p4 = {{in_pkt_data_2_reg_958[7:1]}};

assign lshr_ln7_fu_1896_p4 = {{checkpoint_col[7:1]}};

assign m_axis_spikes_TDATA_int_regslice = {{{trunc_ln873_fu_1810_p1}, {spike_out_weight_read_reg_2007}}, {zext_ln866_reg_2253}};

assign m_axis_spikes_TVALID = regslice_both_m_axis_spikes_V_data_V_U_vld_out;

assign m_axis_weights_TDATA_int_regslice = tmp_7_fu_1931_p4;

assign m_axis_weights_TVALID = regslice_both_m_axis_weights_V_data_V_U_vld_out;

assign new_elig_1_fu_1839_p2 = ($signed(sext_ln548_fu_1835_p1) + $signed(9'd32));

assign new_elig_fu_1754_p2 = ($signed(sext_ln541_fu_1750_p1) + $signed(9'd32));

assign op_mode_fu_1382_p1 = mode_reg[1:0];

assign or_ln711_fu_1456_p2 = (xor_ln711_fu_1450_p2 | reset_fu_1334_p3);

assign or_ln889_fu_1630_p2 = (xor_ln889_fu_1615_p2 | xor_ln889_1_fu_1625_p2);

assign or_ln895_fu_1621_p2 = (weight_read_mode_reg_2114 | checkpoint_mode_reg_2140);

assign p_ZL13weight_memory_0_we1_out = p_ZL13weight_memory_0_we1_local;

assign p_ZL13weight_memory_1_we1_out = p_ZL13weight_memory_1_we1_local;

assign p_ZL15pre_eligibility_0_we1_out = p_ZL15pre_eligibility_0_we1_local;

assign p_ZL15pre_eligibility_1_we1_out = p_ZL15pre_eligibility_1_we1_local;

assign p_ZL16post_eligibility_0_we1_out = p_ZL16post_eligibility_0_we1_local;

assign p_ZL16post_eligibility_1_we1_out = p_ZL16post_eligibility_1_we1_local;

assign reset_fu_1334_p3 = ctrl_reg[32'd1];

assign s_axis_data_TREADY = regslice_both_s_axis_data_V_data_V_U_ack_in;

assign s_axis_spikes_TREADY = regslice_both_s_axis_spikes_V_data_V_U_ack_in;

assign s_axis_weights_TREADY = regslice_both_s_axis_weights_V_data_V_U_ack_in;

assign select_ln541_fu_1743_p3 = ((trunc_ln541_reg_2344[0:0] == 1'b1) ? p_ZL15pre_eligibility_1_q0 : p_ZL15pre_eligibility_0_q0);

assign select_ln542_fu_1779_p3 = ((icmp_ln542_fu_1774_p2[0:0] == 1'b1) ? 8'd127 : trunc_ln542_reg_2366);

assign select_ln548_fu_1828_p3 = ((trunc_ln548_reg_2258[0:0] == 1'b1) ? p_ZL16post_eligibility_1_q0 : p_ZL16post_eligibility_0_q0);

assign select_ln549_fu_1864_p3 = ((icmp_ln549_fu_1859_p2[0:0] == 1'b1) ? 8'd127 : trunc_ln549_reg_2390);

assign select_ln900_fu_1924_p3 = ((trunc_ln900_reg_2404[0:0] == 1'b1) ? p_ZL13weight_memory_1_q0 : p_ZL13weight_memory_0_q0);

assign sext_ln541_fu_1750_p1 = $signed(select_ln541_fu_1743_p3);

assign sext_ln548_fu_1835_p1 = $signed(select_ln548_fu_1828_p3);

assign status_fu_1971_p8 = {{{{{{{op_mode_reg_2128}, {encoder_enable_reg_2135}}, {empty_59_fu_456}}, {1'd0}}, {stdp_active_reg_2146}}, {snn_busy_read_reg_1997}}, {snn_ready_read_reg_2002}};

assign status_reg = status_fu_1971_p8;

assign stdp_active_fu_1406_p2 = (stdp_mode_fu_1400_p2 & learning_enable_fu_1350_p3);

assign stdp_mode_fu_1400_p2 = ((op_mode_fu_1382_p1 == 2'd1) ? 1'b1 : 1'b0);

assign t_2_fu_1653_p2 = (t_fu_452 + 16'd1);

assign threshold_fu_1430_p1 = config_reg[15:0];

assign time_steps_1_fu_1422_p3 = ((icmp_ln703_fu_1412_p2[0:0] == 1'b1) ? 16'd1 : time_steps_fu_1418_p1);

assign time_steps_fu_1418_p1 = time_steps_reg[15:0];

assign tmp_1_nbreadreq_fu_659_p9 = s_axis_spikes_TVALID_int_regslice;

assign tmp_4_nbreadreq_fu_604_p9 = s_axis_data_TVALID_int_regslice;

assign tmp_5_fu_1538_p3 = {{trunc_ln767_fu_1534_p1}, {lshr_ln4_fu_1524_p4}};

assign tmp_6_nbwritereq_fu_753_p9 = m_axis_weights_TREADY_int_regslice;

assign tmp_7_fu_1931_p4 = {{{select_ln900_fu_1924_p3}, {checkpoint_col_load_reg_2399}}, {8'd0}};

assign tmp_nbreadreq_fu_538_p9 = s_axis_weights_TVALID_int_regslice;

assign tmp_s_nbreadreq_fu_652_p3 = encoder_spikes_empty_n;

assign trunc_ln541_fu_1723_p1 = in_pkt_data_2_reg_958[0:0];

assign trunc_ln542_fu_1770_p1 = new_elig_fu_1754_p2[7:0];

assign trunc_ln548_fu_1589_p1 = spike_out_neuron_id_read_reg_2012[0:0];

assign trunc_ln549_fu_1855_p1 = new_elig_1_fu_1839_p2[7:0];

assign trunc_ln767_fu_1534_p1 = s_axis_weights_TDATA_int_regslice[7:0];

assign trunc_ln827_fu_1695_p1 = s_axis_spikes_TDATA_int_regslice[17:0];

assign trunc_ln846_fu_1703_p1 = in_pkt_data_2_reg_958[7:0];

assign trunc_ln854_fu_1718_p1 = timestamp[15:0];

assign trunc_ln873_fu_1810_p1 = timestamp[13:0];

assign trunc_ln883_fu_1823_p1 = reg_1248[15:0];

assign trunc_ln900_fu_1892_p1 = checkpoint_col[0:0];

assign weight_sum_reg = $signed(grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1135_weight_sum_out);

assign xor_ln711_fu_1450_p2 = (initialized ^ 1'd1);

assign xor_ln889_1_fu_1625_p2 = (learning_params_rstdp_enable_reg_2047 ^ 1'd1);

assign xor_ln889_fu_1615_p2 = (1'd1 ^ and_ln889_fu_1611_p2);

assign zext_ln541_fu_1737_p1 = lshr_ln6_fu_1727_p4;

assign zext_ln548_fu_1601_p1 = lshr_ln5_fu_1592_p4;

assign zext_ln767_fu_1546_p1 = tmp_5_fu_1538_p3;

assign zext_ln866_fu_1586_p1 = spike_out_neuron_id_read_reg_2012;

assign zext_ln900_fu_1906_p1 = lshr_ln7_fu_1896_p4;

always @ (posedge ap_clk) begin
    zext_ln866_reg_2253[9:8] <= 2'b00;
end


reg find_kernel_block = 0;

`include "snn_top_hls_hls_deadlock_kernel_monitor_top.vh"


endmodule 

