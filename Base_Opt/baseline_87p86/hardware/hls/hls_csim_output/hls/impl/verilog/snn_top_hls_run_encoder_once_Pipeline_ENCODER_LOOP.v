





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_run_encoder_once_Pipeline_ENCODER_LOOP (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        encoder_spikes_din,
        encoder_spikes_full_n,
        encoder_spikes_write,
        time_r,
        config_num_channels_val,
        config_baseline_val,
        config_encoding_type_val,
        config_two_neuron_enable_val,
        zext_ln108,
        config_default_weight_val,
        latency_window_reset_1,
        zext_ln137_13,
        config_delta_decay_val,
        config_delta_threshold_val,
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

parameter    ap_ST_fsm_pp0_stage0 = 4'd1;
parameter    ap_ST_fsm_pp0_stage1 = 4'd2;
parameter    ap_ST_fsm_pp0_stage2 = 4'd4;
parameter    ap_ST_fsm_pp0_stage3 = 4'd8;

input   ap_clk;
input   ap_rst;
input   ap_start;
output   ap_done;
output   ap_idle;
output   ap_ready;
output  [40:0] encoder_spikes_din;
input   encoder_spikes_full_n;
output   encoder_spikes_write;
input  [31:0] time_r;
input  [15:0] config_num_channels_val;
input  [7:0] config_baseline_val;
input  [3:0] config_encoding_type_val;
input  [0:0] config_two_neuron_enable_val;
input  [15:0] zext_ln108;
input  [7:0] config_default_weight_val;
input  [0:0] latency_window_reset_1;
input  [15:0] zext_ln137_13;
input  [15:0] config_delta_decay_val;
input  [15:0] config_delta_threshold_val;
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

reg ap_idle;
reg[40:0] encoder_spikes_din;
reg encoder_spikes_write;
reg[31:0] encoder_spike_counter_o;
reg encoder_spike_counter_o_ap_vld;

(* fsm_encoding = "none" *) reg   [3:0] ap_CS_fsm;
wire    ap_CS_fsm_pp0_stage0;
reg    ap_enable_reg_pp0_iter0;
reg    ap_enable_reg_pp0_iter1;
reg    ap_enable_reg_pp0_iter2;
reg    ap_idle_pp0;
wire    ap_CS_fsm_pp0_stage3;
reg   [0:0] icmp_ln194_1_reg_2352;
reg   [0:0] icmp_ln194_1_reg_2352_pp0_iter1_reg;
reg   [0:0] p_ZL22encoder_temporal_fired_0_load_2_reg_2511;
reg   [0:0] p_ZL22encoder_temporal_fired_0_load_2_reg_2511_pp0_iter1_reg;
reg   [0:0] icmp_ln137_3_reg_2686;
wire   [0:0] grp_nbwritereq_fu_226_p3;
wire   [0:0] latency_window_reset_1_read_reg_2179;
reg    ap_predicate_op523_write_state8;
reg   [0:0] icmp_ln110_3_reg_2694;
reg    ap_predicate_op533_write_state8;
reg   [0:0] icmp_ln163_3_reg_2702;
reg    ap_predicate_op543_write_state8;
reg    ap_block_state8_pp0_stage3_iter1_grp3;
reg    ap_block_pp0_stage3_subdone;
reg    ap_enable_reg_pp0_iter0_reg;
reg   [0:0] icmp_ln192_reg_2287;
reg    ap_condition_exit_pp0_iter0_stage3;
wire    ap_loop_exit_ready;
reg    ap_ready_int;
reg   [15:0] lfsr;
reg    encoder_spikes_blk_n;
wire    ap_CS_fsm_pp0_stage1;
wire    ap_block_pp0_stage1_grp1;
reg   [0:0] icmp_ln194_reg_2314;
reg   [0:0] icmp_ln110_reg_2595;
reg   [0:0] icmp_ln194_reg_2314_pp0_iter1_reg;
wire    ap_CS_fsm_pp0_stage2;
wire    ap_block_pp0_stage2_grp2;
reg   [0:0] icmp_ln110_2_reg_2599;
reg   [0:0] p_ZL22encoder_temporal_fired_0_load_reg_2382;
reg   [0:0] icmp_ln137_reg_2587;
reg   [0:0] p_ZL22encoder_temporal_fired_1_load_reg_2391;
reg   [0:0] icmp_ln137_2_reg_2591;
reg   [0:0] p_ZL22encoder_temporal_fired_1_load_reg_2391_pp0_iter1_reg;
reg   [0:0] icmp_ln163_reg_2663;
reg   [0:0] icmp_ln163_2_reg_2756;
reg   [0:0] icmp_ln110_1_reg_2577;
reg   [0:0] tmp_9_reg_2718;
reg   [0:0] p_ZL22encoder_temporal_fired_0_load_1_reg_2563;
reg   [0:0] icmp_ln137_1_reg_2710;
reg   [0:0] tmp_12_reg_2714;
reg   [0:0] icmp_ln163_1_reg_2727;
reg   [0:0] tmp_8_reg_2731;
wire    ap_block_pp0_stage0_grp4;
reg   [0:0] icmp_ln163_4_reg_2783;
reg   [0:0] tmp_19_reg_2805;
reg   [0:0] p_ZL22encoder_temporal_fired_1_load_1_reg_2603;
reg   [0:0] icmp_ln137_4_reg_2760;
reg   [0:0] p_ZL22encoder_temporal_fired_1_load_1_reg_2603_pp0_iter1_reg;
reg   [0:0] tmp_24_reg_2797;
reg   [0:0] icmp_ln110_4_reg_2779;
reg   [0:0] tmp_21_reg_2801;
wire    ap_block_pp0_stage3_grp3;
reg   [0:0] icmp_ln163_5_reg_2706;
reg   [0:0] p_ZL22encoder_temporal_fired_1_load_2_reg_2525;
reg   [0:0] p_ZL22encoder_temporal_fired_1_load_2_reg_2525_pp0_iter1_reg;
reg   [0:0] icmp_ln137_5_reg_2690;
reg   [0:0] icmp_ln110_5_reg_2698;
reg    ap_predicate_op551_write_state9;
reg    ap_predicate_op559_write_state9;
reg    ap_predicate_op567_write_state9;
reg    ap_predicate_op577_write_state9;
reg    ap_predicate_op587_write_state9;
reg    ap_predicate_op597_write_state9;
reg    ap_block_state9_pp0_stage0_iter2_grp4;
reg    ap_block_pp0_stage0_11001;
wire    ap_block_pp0_stage0_11001_grp0;
reg    ap_block_pp0_stage0_subdone_grp0_done_reg;
wire    ap_block_pp0_stage0_subdone_grp0;
reg    ap_block_pp0_stage0_subdone;
wire   [0:0] latency_window_reset_1_read_read_fu_178_p2;
reg    ap_block_pp0_stage0_11001_grp4;
wire   [0:0] config_two_neuron_enable_val_read_read_fu_196_p2;
wire   [3:0] config_encoding_type_val_read_read_fu_202_p2;
wire   [31:0] time_read_reg_2223;
wire   [23:0] zext_ln137_13_cast_fu_581_p1;
reg   [23:0] zext_ln137_13_cast_reg_2247;
wire   [23:0] zext_ln108_cast_fu_585_p1;
reg   [23:0] zext_ln108_cast_reg_2257;
wire   [32:0] zext_ln137_fu_589_p1;
reg   [32:0] zext_ln137_reg_2267;
reg   [9:0] ch_2_reg_2277;
reg   [9:0] ch_2_reg_2277_pp0_iter1_reg;
wire   [0:0] icmp_ln192_fu_601_p2;
wire   [63:0] zext_ln192_fu_607_p1;
reg   [63:0] zext_ln192_reg_2291;
wire   [8:0] lshr_ln_fu_621_p4;
reg   [8:0] lshr_ln_reg_2297;
reg   [8:0] lshr_ln_reg_2297_pp0_iter1_reg;
wire   [63:0] zext_ln192_2_fu_631_p1;
reg   [63:0] zext_ln192_2_reg_2304;
wire   [0:0] icmp_ln194_fu_639_p2;
reg   [8:0] p_ZL22encoder_temporal_fired_0_addr_reg_2323;
reg   [8:0] p_ZL22encoder_temporal_fired_0_addr_reg_2323_pp0_iter1_reg;
reg   [8:0] p_ZL22encoder_temporal_fired_1_addr_reg_2329;
reg   [8:0] p_ZL22encoder_temporal_fired_1_addr_reg_2329_pp0_iter1_reg;
reg   [8:0] p_ZL17encoder_phase_acc_0_addr_reg_2335;
reg   [8:0] p_ZL17encoder_phase_acc_0_addr_reg_2335_pp0_iter1_reg;
reg   [8:0] p_ZL17encoder_phase_acc_1_addr_reg_2341;
reg   [8:0] p_ZL17encoder_phase_acc_1_addr_reg_2341_pp0_iter1_reg;
wire   [9:0] or_ln_fu_645_p3;
reg   [9:0] or_ln_reg_2347;
wire   [0:0] icmp_ln194_1_fu_657_p2;
reg   [7:0] input_reg_2361;
wire    ap_block_pp0_stage1_11001_grp0;
reg    ap_block_pp0_stage1_subdone_grp0_done_reg;
wire    ap_block_pp0_stage1_subdone_grp0;
reg    ap_block_pp0_stage1_subdone;
wire   [7:0] on_val_fu_678_p3;
reg   [7:0] on_val_reg_2368;
wire   [7:0] off_val_fu_686_p3;
reg   [7:0] off_val_reg_2375;
reg    ap_predicate_op388_write_state6;
reg    ap_predicate_op402_write_state6;
reg    ap_predicate_op413_write_state6;
reg    ap_block_state6_pp0_stage1_iter1_grp1;
reg    ap_block_pp0_stage1_11001_grp1;
reg   [15:0] p_ZL17encoder_phase_acc_0_load_reg_2400;
reg   [15:0] p_ZL17encoder_phase_acc_1_load_reg_2405;
wire   [63:0] zext_ln192_3_fu_694_p1;
reg   [63:0] zext_ln192_3_reg_2410;
reg   [7:0] value_8_reg_2416;
wire   [7:0] on_val_1_fu_718_p3;
reg   [7:0] on_val_1_reg_2423;
wire   [7:0] off_val_1_fu_726_p3;
reg   [7:0] off_val_1_reg_2430;
reg   [8:0] p_ZL22encoder_temporal_fired_0_addr_2_reg_2437;
reg   [8:0] p_ZL22encoder_temporal_fired_1_addr_2_reg_2443;
reg   [8:0] p_ZL17encoder_phase_acc_0_addr_2_reg_2449;
reg   [8:0] p_ZL17encoder_phase_acc_1_addr_2_reg_2455;
reg   [8:0] p_ZL22encoder_temporal_fired_0_addr_1_reg_2461;
wire    ap_block_pp0_stage2_11001_grp0;
reg    ap_block_pp0_stage2_subdone_grp0_done_reg;
wire    ap_block_pp0_stage2_subdone_grp0;
reg    ap_block_pp0_stage2_subdone;
reg   [15:0] spike_prob_1_reg_2466;
reg   [15:0] spike_delay_reg_2471;
reg   [31:0] p_ZL22encoder_temporal_start_0_load_reg_2476;
reg   [15:0] spike_delay_2_reg_2481;
reg   [31:0] p_ZL22encoder_temporal_start_1_load_reg_2486;
reg   [15:0] spike_prob_reg_2491;
reg   [15:0] spike_prob_2_reg_2496;
reg   [8:0] p_ZL22encoder_temporal_fired_1_addr_1_reg_2501;
reg   [15:0] spike_prob_4_reg_2506;
reg   [15:0] spike_delay_3_reg_2515;
reg   [15:0] spike_delay_5_reg_2529;
reg   [15:0] spike_prob_3_reg_2539;
reg   [15:0] spike_prob_5_reg_2544;
wire   [15:0] add_ln155_3_fu_941_p2;
reg   [15:0] add_ln155_3_reg_2549;
wire   [15:0] add_ln155_5_fu_950_p2;
reg   [15:0] add_ln155_5_reg_2556;
wire    ap_block_pp0_stage3_11001_grp0;
reg    ap_block_pp0_stage3_subdone_grp0_done_reg;
wire    ap_block_pp0_stage3_subdone_grp0;
reg   [15:0] spike_delay_1_reg_2567;
wire   [0:0] icmp_ln110_1_fu_1040_p2;
reg   [8:0] p_ZL17encoder_phase_acc_0_addr_1_reg_2581;
wire   [0:0] icmp_ln137_fu_1057_p2;
wire   [0:0] icmp_ln137_2_fu_1074_p2;
wire   [0:0] icmp_ln110_fu_1125_p2;
wire   [0:0] icmp_ln110_2_fu_1188_p2;
reg    ap_block_pp0_stage3_11001_grp3;
reg   [15:0] spike_delay_4_reg_2607;
reg   [8:0] p_ZL17encoder_phase_acc_1_addr_1_reg_2617;
wire   [32:0] add_ln137_3_fu_1224_p2;
reg   [32:0] add_ln137_3_reg_2623;
wire   [32:0] add_ln137_5_fu_1237_p2;
reg   [32:0] add_ln137_5_reg_2628;
wire   [15:0] select_ln158_3_fu_1251_p3;
reg   [15:0] select_ln158_3_reg_2633;
wire   [15:0] select_ln158_5_fu_1267_p3;
reg   [15:0] select_ln158_5_reg_2639;
wire   [32:0] add_ln137_1_fu_1292_p2;
reg   [32:0] add_ln137_1_reg_2645;
wire   [15:0] add_ln155_1_fu_1301_p2;
reg   [15:0] add_ln155_1_reg_2650;
wire   [15:0] select_ln158_fu_1325_p3;
reg   [15:0] select_ln158_reg_2657;
wire   [0:0] icmp_ln163_fu_1333_p2;
wire   [15:0] add_ln155_2_fu_1341_p2;
reg   [15:0] add_ln155_2_reg_2667;
wire   [32:0] add_ln137_4_fu_1353_p2;
reg   [32:0] add_ln137_4_reg_2674;
wire   [15:0] add_ln155_4_fu_1362_p2;
reg   [15:0] add_ln155_4_reg_2679;
wire   [0:0] icmp_ln137_3_fu_1368_p2;
wire   [0:0] icmp_ln137_5_fu_1372_p2;
wire   [0:0] icmp_ln110_3_fu_1422_p2;
wire   [0:0] icmp_ln110_5_fu_1485_p2;
wire   [0:0] icmp_ln163_3_fu_1490_p2;
wire   [0:0] icmp_ln163_5_fu_1499_p2;
wire   [0:0] icmp_ln137_1_fu_1508_p2;
wire   [15:0] select_ln158_1_fu_1526_p3;
reg   [15:0] select_ln158_1_reg_2722;
wire   [0:0] icmp_ln163_1_fu_1534_p2;
wire   [8:0] trunc_ln203_fu_1539_p1;
reg   [8:0] trunc_ln203_reg_2735;
wire   [15:0] select_ln158_2_fu_1631_p3;
reg   [15:0] select_ln158_2_reg_2751;
wire   [0:0] icmp_ln163_2_fu_1639_p2;
wire   [0:0] icmp_ln137_4_fu_1644_p2;
wire   [15:0] select_ln158_4_fu_1656_p3;
reg   [15:0] select_ln158_4_reg_2764;
wire   [0:0] icmp_ln110_4_fu_1883_p2;
wire   [0:0] icmp_ln163_4_fu_1888_p2;
reg   [7:0] tmp_16_reg_2787;
wire    ap_block_pp0_stage0;
wire    ap_block_pp0_stage1_grp0;
wire    ap_block_pp0_stage2_grp0;
reg    ap_block_pp0_stage1_11001;
wire    ap_block_pp0_stage3_grp0;
reg    ap_predicate_op435_write_state7;
reg    ap_predicate_op440_write_state7;
reg    ap_predicate_op448_write_state7;
reg    ap_predicate_op461_write_state7;
reg    ap_predicate_op471_write_state7;
reg    ap_predicate_op484_write_state7;
reg    ap_block_state7_pp0_stage2_iter1_grp2;
reg    ap_block_pp0_stage2_11001;
wire   [15:0] random_4_fu_1869_p3;
wire   [15:0] random_5_fu_1469_p4;
wire   [15:0] random_1_fu_1026_p3;
wire   [15:0] random_2_fu_1172_p4;
reg    ap_predicate_pred372_state7;
reg    ap_block_pp0_stage3_11001;
reg    ap_predicate_pred903_state5;
reg    ap_predicate_pred911_state4;
reg    ap_predicate_pred916_state4;
wire   [31:0] grp_fu_575_p2;
reg    ap_block_pp0_stage2_11001_grp2;
reg   [9:0] ch_fu_156;
wire   [9:0] ch_3_fu_1275_p2;
wire    ap_loop_init;
reg   [9:0] ap_sig_allocacmp_ch_2;
wire  signed [40:0] sext_ln92_4_fu_1558_p1;
reg    ap_block_pp0_stage1_01001_grp1;
wire  signed [40:0] sext_ln92_1_fu_1585_p1;
wire  signed [40:0] sext_ln92_fu_1612_p1;
wire  signed [40:0] sext_ln92_5_fu_1677_p1;
reg    ap_block_pp0_stage2_01001_grp2;
wire  signed [40:0] sext_ln92_3_fu_1695_p1;
wire  signed [40:0] sext_ln92_2_fu_1719_p1;
wire  signed [40:0] sext_ln92_8_fu_1750_p1;
wire  signed [40:0] sext_ln92_7_fu_1776_p1;
wire  signed [40:0] sext_ln92_6_fu_1807_p1;
wire  signed [40:0] sext_ln92_13_fu_1921_p1;
reg    ap_block_pp0_stage3_01001_grp3;
wire  signed [40:0] sext_ln92_10_fu_1947_p1;
wire  signed [40:0] sext_ln92_9_fu_1973_p1;
wire  signed [40:0] sext_ln92_14_fu_1999_p1;
reg    ap_block_pp0_stage0_01001_grp4;
wire  signed [40:0] sext_ln92_12_fu_2025_p1;
wire  signed [40:0] sext_ln92_11_fu_2051_p1;
wire  signed [40:0] sext_ln92_17_fu_2077_p1;
wire  signed [40:0] sext_ln92_16_fu_2103_p1;
wire  signed [40:0] sext_ln92_15_fu_2129_p1;
reg    p_ZL13encoder_frame_0_ce0_local;
reg    p_ZL22encoder_temporal_start_0_we1_local;
reg   [31:0] p_ZL22encoder_temporal_start_0_d1_local;
reg    p_ZL22encoder_temporal_start_0_ce1_local;
reg   [8:0] p_ZL22encoder_temporal_start_0_address1_local;
reg    p_ZL22encoder_temporal_start_0_ce0_local;
reg   [8:0] p_ZL22encoder_temporal_start_0_address0_local;
reg    p_ZL22encoder_temporal_fired_0_ce0_local;
reg   [8:0] p_ZL22encoder_temporal_fired_0_address0_local;
reg    p_ZL22encoder_temporal_fired_0_ce1_local;
reg    ap_predicate_pred1189_state3;
reg   [8:0] p_ZL22encoder_temporal_fired_0_address1_local;
reg    p_ZL22encoder_temporal_fired_0_we1_local;
reg    ap_predicate_pred844_state3;
reg   [0:0] p_ZL22encoder_temporal_fired_0_d1_local;
reg    ap_predicate_pred792_state3;
reg    ap_predicate_pred807_state4;
reg    ap_predicate_pred1245_state6;
reg    p_ZL22encoder_temporal_fired_1_ce0_local;
reg   [8:0] p_ZL22encoder_temporal_fired_1_address0_local;
reg    p_ZL22encoder_temporal_fired_1_we1_local;
reg   [0:0] p_ZL22encoder_temporal_fired_1_d1_local;
reg    p_ZL22encoder_temporal_fired_1_ce1_local;
reg   [8:0] p_ZL22encoder_temporal_fired_1_address1_local;
reg    ap_predicate_pred1267_state3;
reg    ap_predicate_pred884_state3;
reg    ap_predicate_pred1302_state6;
reg    p_ZL22encoder_temporal_start_1_we1_local;
reg   [31:0] p_ZL22encoder_temporal_start_1_d1_local;
reg    p_ZL22encoder_temporal_start_1_ce1_local;
reg   [8:0] p_ZL22encoder_temporal_start_1_address1_local;
reg    p_ZL22encoder_temporal_start_1_ce0_local;
reg   [8:0] p_ZL22encoder_temporal_start_1_address0_local;
reg    p_ZL17encoder_phase_acc_0_ce0_local;
reg   [8:0] p_ZL17encoder_phase_acc_0_address0_local;
reg    p_ZL17encoder_phase_acc_0_we1_local;
reg    ap_predicate_pred811_state4;
reg   [15:0] p_ZL17encoder_phase_acc_0_d1_local;
reg    p_ZL17encoder_phase_acc_0_ce1_local;
reg   [8:0] p_ZL17encoder_phase_acc_0_address1_local;
wire   [15:0] sub_ln165_3_fu_1494_p2;
reg    ap_predicate_pred1364_state6;
reg    ap_predicate_pred283_state6;
wire   [15:0] sub_ln165_1_fu_1730_p2;
reg    ap_predicate_pred287_state7;
wire   [15:0] sub_ln165_fu_1787_p2;
reg    p_ZL17encoder_phase_acc_1_ce0_local;
reg   [8:0] p_ZL17encoder_phase_acc_1_address0_local;
reg    p_ZL17encoder_phase_acc_1_we1_local;
reg   [15:0] p_ZL17encoder_phase_acc_1_d1_local;
reg    p_ZL17encoder_phase_acc_1_ce1_local;
reg   [8:0] p_ZL17encoder_phase_acc_1_address1_local;
wire   [15:0] sub_ln165_5_fu_1503_p2;
reg    ap_predicate_pred1413_state6;
wire   [15:0] sub_ln165_2_fu_1818_p2;
wire   [15:0] sub_ln165_4_fu_1892_p2;
reg    p_ZL13encoder_frame_1_ce0_local;
wire    ap_block_pp0_stage0_grp0;
wire   [15:0] zext_ln192_1_fu_617_p1;
wire   [15:0] zext_ln192_4_fu_653_p1;
wire   [0:0] icmp_ln65_fu_663_p2;
wire   [7:0] sub_ln66_fu_668_p2;
wire   [7:0] sub_ln70_fu_673_p2;
wire   [0:0] icmp_ln65_1_fu_703_p2;
wire   [7:0] sub_ln66_1_fu_708_p2;
wire   [7:0] sub_ln70_1_fu_713_p2;
wire   [15:0] mul_ln108_1_fu_737_p0;
wire   [7:0] mul_ln108_1_fu_737_p1;
wire   [23:0] mul_ln108_1_fu_737_p2;
wire   [7:0] xor_ln136_fu_752_p2;
wire   [7:0] mul_ln136_fu_761_p0;
wire   [15:0] mul_ln136_fu_761_p1;
wire   [23:0] mul_ln136_fu_761_p2;
wire   [7:0] xor_ln136_2_fu_776_p2;
wire   [7:0] mul_ln136_2_fu_785_p0;
wire   [15:0] mul_ln136_2_fu_785_p1;
wire   [23:0] mul_ln136_2_fu_785_p2;
wire   [15:0] mul_ln108_fu_803_p0;
wire   [7:0] mul_ln108_fu_803_p1;
wire   [23:0] mul_ln108_fu_803_p2;
wire   [15:0] mul_ln108_2_fu_821_p0;
wire   [7:0] mul_ln108_2_fu_821_p1;
wire   [23:0] mul_ln108_2_fu_821_p2;
wire   [15:0] mul_ln108_4_fu_839_p0;
wire   [7:0] mul_ln108_4_fu_839_p1;
wire   [23:0] mul_ln108_4_fu_839_p2;
wire   [7:0] xor_ln136_3_fu_854_p2;
wire   [7:0] mul_ln136_3_fu_863_p0;
wire   [15:0] mul_ln136_3_fu_863_p1;
wire   [23:0] mul_ln136_3_fu_863_p2;
wire   [7:0] xor_ln136_5_fu_878_p2;
wire   [7:0] mul_ln136_5_fu_887_p0;
wire   [15:0] mul_ln136_5_fu_887_p1;
wire   [23:0] mul_ln136_5_fu_887_p2;
wire   [15:0] mul_ln108_3_fu_905_p0;
wire   [7:0] mul_ln108_3_fu_905_p1;
wire   [23:0] mul_ln108_3_fu_905_p2;
wire   [15:0] mul_ln108_5_fu_923_p0;
wire   [7:0] mul_ln108_5_fu_923_p1;
wire   [23:0] mul_ln108_5_fu_923_p2;
wire   [15:0] zext_ln154_3_fu_938_p1;
wire   [15:0] zext_ln154_5_fu_947_p1;
wire   [7:0] xor_ln136_1_fu_956_p2;
wire   [7:0] mul_ln136_1_fu_965_p0;
wire   [15:0] mul_ln136_1_fu_965_p1;
wire   [23:0] mul_ln136_1_fu_965_p2;
wire   [0:0] tmp_27_fu_984_p3;
wire   [0:0] trunc_ln41_1_fu_980_p1;
wire   [0:0] tmp_28_fu_992_p3;
wire   [0:0] tmp_30_fu_1000_p3;
wire   [0:0] xor_ln42_9_fu_1014_p2;
wire   [0:0] xor_ln42_8_fu_1008_p2;
wire   [0:0] xor_ln42_1_fu_1020_p2;
wire   [14:0] grp_fu_543_p4;
wire   [32:0] zext_ln137_1_fu_1045_p1;
wire   [32:0] zext_ln137_2_fu_1048_p1;
wire   [32:0] add_ln137_fu_1051_p2;
wire   [32:0] zext_ln137_5_fu_1062_p1;
wire   [32:0] zext_ln137_6_fu_1065_p1;
wire   [32:0] add_ln137_2_fu_1068_p2;
wire   [0:0] tmp_25_fu_1083_p3;
wire   [0:0] tmp_26_fu_1091_p3;
wire   [0:0] trunc_ln41_fu_1079_p1;
wire   [0:0] grp_fu_553_p3;
wire   [0:0] xor_ln42_6_fu_1105_p2;
wire   [0:0] xor_ln42_7_fu_1099_p2;
wire   [0:0] xor_ln42_fu_1111_p2;
wire   [15:0] random_fu_1117_p3;
wire   [0:0] tmp_37_fu_1138_p3;
wire   [0:0] tmp_31_fu_1130_p3;
wire   [0:0] tmp_38_fu_1146_p3;
wire   [0:0] xor_ln42_11_fu_1160_p2;
wire   [0:0] xor_ln42_10_fu_1154_p2;
wire   [0:0] xor_ln42_2_fu_1166_p2;
wire   [13:0] grp_fu_561_p4;
wire   [7:0] xor_ln136_4_fu_1193_p2;
wire   [7:0] mul_ln136_4_fu_1202_p0;
wire   [15:0] mul_ln136_4_fu_1202_p1;
wire   [23:0] mul_ln136_4_fu_1202_p2;
wire   [32:0] zext_ln137_7_fu_1217_p1;
wire   [32:0] zext_ln137_8_fu_1221_p1;
wire   [32:0] zext_ln137_11_fu_1230_p1;
wire   [32:0] zext_ln137_12_fu_1234_p1;
wire   [0:0] icmp_ln158_3_fu_1243_p2;
wire   [15:0] sub_ln159_3_fu_1247_p2;
wire   [0:0] icmp_ln158_5_fu_1259_p2;
wire   [15:0] sub_ln159_5_fu_1263_p2;
wire   [32:0] zext_ln137_3_fu_1285_p1;
wire   [32:0] zext_ln137_4_fu_1289_p1;
wire   [15:0] zext_ln154_1_fu_1298_p1;
wire   [15:0] zext_ln154_fu_1307_p1;
wire   [15:0] add_ln155_fu_1310_p2;
wire   [0:0] icmp_ln158_fu_1315_p2;
wire   [15:0] sub_ln159_fu_1320_p2;
wire   [15:0] zext_ln154_2_fu_1338_p1;
wire   [32:0] zext_ln137_9_fu_1346_p1;
wire   [32:0] zext_ln137_10_fu_1350_p1;
wire   [15:0] zext_ln154_4_fu_1359_p1;
wire   [0:0] trunc_ln41_2_fu_1376_p1;
wire   [0:0] tmp_40_fu_1380_p3;
wire   [0:0] tmp_46_fu_1388_p3;
wire   [0:0] xor_ln42_13_fu_1402_p2;
wire   [0:0] xor_ln42_12_fu_1396_p2;
wire   [0:0] xor_ln42_3_fu_1408_p2;
wire   [15:0] random_3_fu_1414_p3;
wire   [0:0] tmp_52_fu_1435_p3;
wire   [0:0] tmp_51_fu_1427_p3;
wire   [0:0] tmp_53_fu_1443_p3;
wire   [0:0] xor_ln42_17_fu_1457_p2;
wire   [0:0] xor_ln42_16_fu_1451_p2;
wire   [0:0] xor_ln42_5_fu_1463_p2;
wire   [0:0] icmp_ln158_1_fu_1518_p2;
wire   [15:0] sub_ln159_1_fu_1522_p2;
wire   [13:0] trunc_ln88_4_fu_1542_p1;
wire   [32:0] or_ln92_8_fu_1545_p6;
wire   [13:0] trunc_ln88_1_fu_1569_p1;
wire   [32:0] or_ln92_7_fu_1572_p6;
wire   [13:0] trunc_ln88_fu_1596_p1;
wire   [32:0] or_ln92_3_fu_1599_p6;
wire   [0:0] icmp_ln158_2_fu_1623_p2;
wire   [15:0] sub_ln159_2_fu_1627_p2;
wire   [0:0] icmp_ln158_4_fu_1648_p2;
wire   [15:0] sub_ln159_4_fu_1652_p2;
wire   [13:0] trunc_ln88_5_fu_1664_p1;
wire   [32:0] or_ln92_1_fu_1667_p5;
wire   [13:0] trunc_ln88_3_fu_1682_p1;
wire   [32:0] or_ln92_5_fu_1685_p5;
wire   [13:0] trunc_ln88_2_fu_1706_p1;
wire   [32:0] or_ln92_s_fu_1709_p5;
wire   [13:0] trunc_ln88_8_fu_1735_p1;
wire   [32:0] or_ln92_6_fu_1738_p6;
wire   [13:0] trunc_ln88_7_fu_1761_p1;
wire   [32:0] or_ln92_4_fu_1764_p6;
wire   [13:0] trunc_ln88_6_fu_1792_p1;
wire   [32:0] or_ln92_2_fu_1795_p6;
wire   [0:0] tmp_47_fu_1827_p3;
wire   [0:0] trunc_ln41_3_fu_1823_p1;
wire   [0:0] tmp_48_fu_1835_p3;
wire   [0:0] tmp_49_fu_1843_p3;
wire   [0:0] xor_ln42_15_fu_1857_p2;
wire   [0:0] xor_ln42_14_fu_1851_p2;
wire   [0:0] xor_ln42_4_fu_1863_p2;
wire   [13:0] trunc_ln88_13_fu_1906_p1;
wire   [32:0] or_ln92_13_fu_1909_p6;
wire   [13:0] trunc_ln88_10_fu_1932_p1;
wire   [32:0] or_ln92_10_fu_1935_p6;
wire   [13:0] trunc_ln88_9_fu_1958_p1;
wire   [32:0] or_ln92_9_fu_1961_p6;
wire   [13:0] trunc_ln88_14_fu_1984_p1;
wire   [32:0] or_ln92_14_fu_1987_p6;
wire   [13:0] trunc_ln88_12_fu_2010_p1;
wire   [32:0] or_ln92_12_fu_2013_p6;
wire   [13:0] trunc_ln88_11_fu_2036_p1;
wire   [32:0] or_ln92_11_fu_2039_p6;
wire   [13:0] trunc_ln88_17_fu_2062_p1;
wire   [32:0] or_ln92_17_fu_2065_p6;
wire   [13:0] trunc_ln88_16_fu_2088_p1;
wire   [32:0] or_ln92_16_fu_2091_p6;
wire   [13:0] trunc_ln88_15_fu_2114_p1;
wire   [32:0] or_ln92_15_fu_2117_p6;
reg    ap_predicate_pred2187_state4;
reg    ap_predicate_pred2197_state4;
reg    ap_predicate_pred283_state5;
reg    ap_predicate_pred2260_state5;
reg    ap_predicate_pred2265_state5;
reg    ap_predicate_pred1357_state5;
reg    ap_predicate_pred2295_state6;
reg    ap_predicate_pred2328_state6;
reg    ap_predicate_pred340_state7;
reg    ap_done_reg;
wire    ap_continue_int;
reg    ap_done_int;
reg    ap_loop_exit_ready_pp0_iter1_reg;
reg    ap_condition_exit_pp0_iter1_stage0;
reg    ap_idle_pp0_0to0;
reg   [3:0] ap_NS_fsm;
wire    ap_enable_pp0;
wire    ap_start_int;
wire    ap_ready_sig;
wire    ap_done_sig;
wire   [23:0] mul_ln108_1_fu_737_p10;
wire   [23:0] mul_ln108_2_fu_821_p10;
wire   [23:0] mul_ln108_3_fu_905_p10;
wire   [23:0] mul_ln108_4_fu_839_p10;
wire   [23:0] mul_ln108_5_fu_923_p10;
wire   [23:0] mul_ln108_fu_803_p10;
wire   [23:0] mul_ln136_1_fu_965_p00;
wire   [23:0] mul_ln136_2_fu_785_p00;
wire   [23:0] mul_ln136_3_fu_863_p00;
wire   [23:0] mul_ln136_4_fu_1202_p00;
wire   [23:0] mul_ln136_5_fu_887_p00;
wire   [23:0] mul_ln136_fu_761_p00;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 4'd1;
#0 ap_enable_reg_pp0_iter1 = 1'b0;
#0 ap_enable_reg_pp0_iter2 = 1'b0;
#0 ap_enable_reg_pp0_iter0_reg = 1'b0;
#0 lfsr = 16'd44257;
#0 ap_block_pp0_stage0_subdone_grp0_done_reg = 1'b0;
#0 ap_block_pp0_stage1_subdone_grp0_done_reg = 1'b0;
#0 ap_block_pp0_stage2_subdone_grp0_done_reg = 1'b0;
#0 ap_block_pp0_stage3_subdone_grp0_done_reg = 1'b0;
#0 ch_fu_156 = 10'd0;
#0 ap_done_reg = 1'b0;
end

snn_top_hls_mul_16ns_8ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 16 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 24 ))
mul_16ns_8ns_24_1_1_U31(
    .din0(mul_ln108_1_fu_737_p0),
    .din1(mul_ln108_1_fu_737_p1),
    .dout(mul_ln108_1_fu_737_p2)
);

snn_top_hls_mul_8ns_16ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 16 ),
    .dout_WIDTH( 24 ))
mul_8ns_16ns_24_1_1_U32(
    .din0(mul_ln136_fu_761_p0),
    .din1(mul_ln136_fu_761_p1),
    .dout(mul_ln136_fu_761_p2)
);

snn_top_hls_mul_8ns_16ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 16 ),
    .dout_WIDTH( 24 ))
mul_8ns_16ns_24_1_1_U33(
    .din0(mul_ln136_2_fu_785_p0),
    .din1(mul_ln136_2_fu_785_p1),
    .dout(mul_ln136_2_fu_785_p2)
);

snn_top_hls_mul_16ns_8ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 16 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 24 ))
mul_16ns_8ns_24_1_1_U34(
    .din0(mul_ln108_fu_803_p0),
    .din1(mul_ln108_fu_803_p1),
    .dout(mul_ln108_fu_803_p2)
);

snn_top_hls_mul_16ns_8ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 16 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 24 ))
mul_16ns_8ns_24_1_1_U35(
    .din0(mul_ln108_2_fu_821_p0),
    .din1(mul_ln108_2_fu_821_p1),
    .dout(mul_ln108_2_fu_821_p2)
);

snn_top_hls_mul_16ns_8ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 16 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 24 ))
mul_16ns_8ns_24_1_1_U36(
    .din0(mul_ln108_4_fu_839_p0),
    .din1(mul_ln108_4_fu_839_p1),
    .dout(mul_ln108_4_fu_839_p2)
);

snn_top_hls_mul_8ns_16ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 16 ),
    .dout_WIDTH( 24 ))
mul_8ns_16ns_24_1_1_U37(
    .din0(mul_ln136_3_fu_863_p0),
    .din1(mul_ln136_3_fu_863_p1),
    .dout(mul_ln136_3_fu_863_p2)
);

snn_top_hls_mul_8ns_16ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 16 ),
    .dout_WIDTH( 24 ))
mul_8ns_16ns_24_1_1_U38(
    .din0(mul_ln136_5_fu_887_p0),
    .din1(mul_ln136_5_fu_887_p1),
    .dout(mul_ln136_5_fu_887_p2)
);

snn_top_hls_mul_16ns_8ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 16 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 24 ))
mul_16ns_8ns_24_1_1_U39(
    .din0(mul_ln108_3_fu_905_p0),
    .din1(mul_ln108_3_fu_905_p1),
    .dout(mul_ln108_3_fu_905_p2)
);

snn_top_hls_mul_16ns_8ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 16 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 24 ))
mul_16ns_8ns_24_1_1_U40(
    .din0(mul_ln108_5_fu_923_p0),
    .din1(mul_ln108_5_fu_923_p1),
    .dout(mul_ln108_5_fu_923_p2)
);

snn_top_hls_mul_8ns_16ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 16 ),
    .dout_WIDTH( 24 ))
mul_8ns_16ns_24_1_1_U41(
    .din0(mul_ln136_1_fu_965_p0),
    .din1(mul_ln136_1_fu_965_p1),
    .dout(mul_ln136_1_fu_965_p2)
);

snn_top_hls_mul_8ns_16ns_24_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 16 ),
    .dout_WIDTH( 24 ))
mul_8ns_16ns_24_1_1_U42(
    .din0(mul_ln136_4_fu_1202_p0),
    .din1(mul_ln136_4_fu_1202_p1),
    .dout(mul_ln136_4_fu_1202_p2)
);

snn_top_hls_flow_control_loop_pipe_sequential_init flow_control_loop_pipe_sequential_init_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst),
    .ap_start(ap_start),
    .ap_ready(ap_ready_sig),
    .ap_done(ap_done_sig),
    .ap_start_int(ap_start_int),
    .ap_loop_init(ap_loop_init),
    .ap_ready_int(ap_ready_int),
    .ap_loop_exit_ready(ap_condition_exit_pp0_iter0_stage3),
    .ap_loop_exit_done(ap_done_int),
    .ap_continue_int(ap_continue_int),
    .ap_done_int(ap_done_int)
);

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_CS_fsm <= ap_ST_fsm_pp0_stage0;
    end else begin
        ap_CS_fsm <= ap_NS_fsm;
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_block_pp0_stage0_subdone_grp0_done_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_pp0_stage0)) begin
            if ((1'b0 == ap_block_pp0_stage0_subdone)) begin
                ap_block_pp0_stage0_subdone_grp0_done_reg <= 1'b0;
            end else if ((1'b0 == ap_block_pp0_stage0_subdone_grp0)) begin
                ap_block_pp0_stage0_subdone_grp0_done_reg <= 1'b1;
            end
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_block_pp0_stage1_subdone_grp0_done_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_pp0_stage1)) begin
            if ((1'b0 == ap_block_pp0_stage1_subdone)) begin
                ap_block_pp0_stage1_subdone_grp0_done_reg <= 1'b0;
            end else if ((1'b0 == ap_block_pp0_stage1_subdone_grp0)) begin
                ap_block_pp0_stage1_subdone_grp0_done_reg <= 1'b1;
            end
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_block_pp0_stage2_subdone_grp0_done_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_pp0_stage2)) begin
            if ((1'b0 == ap_block_pp0_stage2_subdone)) begin
                ap_block_pp0_stage2_subdone_grp0_done_reg <= 1'b0;
            end else if ((1'b0 == ap_block_pp0_stage2_subdone_grp0)) begin
                ap_block_pp0_stage2_subdone_grp0_done_reg <= 1'b1;
            end
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_block_pp0_stage3_subdone_grp0_done_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_pp0_stage3)) begin
            if ((1'b0 == ap_block_pp0_stage3_subdone)) begin
                ap_block_pp0_stage3_subdone_grp0_done_reg <= 1'b0;
            end else if ((1'b0 == ap_block_pp0_stage3_subdone_grp0)) begin
                ap_block_pp0_stage3_subdone_grp0_done_reg <= 1'b1;
            end
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_done_reg <= 1'b0;
    end else begin
        if ((ap_continue_int == 1'b1)) begin
            ap_done_reg <= 1'b0;
        end else if (((ap_loop_exit_ready_pp0_iter1_reg == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
            ap_done_reg <= 1'b1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter0_reg <= 1'b0;
    end else begin
        if ((1'b1 == ap_CS_fsm_pp0_stage0)) begin
            ap_enable_reg_pp0_iter0_reg <= ap_start_int;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter1 <= 1'b0;
    end else begin
        if ((1'b1 == ap_condition_exit_pp0_iter0_stage3)) begin
            ap_enable_reg_pp0_iter1 <= 1'b0;
        end else if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_subdone))) begin
            ap_enable_reg_pp0_iter1 <= ap_enable_reg_pp0_iter0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter2 <= 1'b0;
    end else begin
        if (((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
            ap_enable_reg_pp0_iter2 <= 1'b0;
        end else if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_subdone))) begin
            ap_enable_reg_pp0_iter2 <= ap_enable_reg_pp0_iter1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((ap_idle_pp0_0to0 == 1'b1) & (1'b1 == ap_condition_exit_pp0_iter1_stage0))) begin
        ap_loop_exit_ready_pp0_iter1_reg <= 1'b0;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001))) begin
        ap_loop_exit_ready_pp0_iter1_reg <= ap_loop_exit_ready;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001) & (ap_loop_init == 1'b1))) begin
        ch_fu_156 <= 10'd0;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage3) & (icmp_ln192_reg_2287 == 1'd1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0))) begin
        ch_fu_156 <= ch_3_fu_1275_p2;
    end
end

always @ (posedge ap_clk) begin
    if (((ap_predicate_pred916_state4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0))) begin
        lfsr <= random_2_fu_1172_p4;
    end else if (((ap_predicate_pred911_state4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0))) begin
        lfsr <= random_1_fu_1026_p3;
    end else if (((ap_predicate_pred903_state5 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4))) begin
        lfsr <= random_5_fu_1469_p4;
    end else if (((ap_predicate_pred372_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0))) begin
        lfsr <= random_4_fu_1869_p3;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage0_11001_grp0))) begin
        add_ln137_1_reg_2645 <= add_ln137_1_fu_1292_p2;
        add_ln137_4_reg_2674 <= add_ln137_4_fu_1353_p2;
        add_ln155_2_reg_2667 <= add_ln155_2_fu_1341_p2;
        icmp_ln163_reg_2663 <= icmp_ln163_fu_1333_p2;
        select_ln158_reg_2657 <= select_ln158_fu_1325_p3;
        zext_ln108_cast_reg_2257[15 : 0] <= zext_ln108_cast_fu_585_p1[15 : 0];
        zext_ln137_13_cast_reg_2247[15 : 0] <= zext_ln137_13_cast_fu_581_p1[15 : 0];
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0))) begin
        add_ln137_3_reg_2623 <= add_ln137_3_fu_1224_p2;
        add_ln137_5_reg_2628 <= add_ln137_5_fu_1237_p2;
        icmp_ln110_1_reg_2577 <= icmp_ln110_1_fu_1040_p2;
        icmp_ln110_2_reg_2599 <= icmp_ln110_2_fu_1188_p2;
        icmp_ln110_reg_2595 <= icmp_ln110_fu_1125_p2;
        icmp_ln137_2_reg_2591 <= icmp_ln137_2_fu_1074_p2;
        icmp_ln137_reg_2587 <= icmp_ln137_fu_1057_p2;
        p_ZL17encoder_phase_acc_0_addr_1_reg_2581 <= zext_ln192_2_reg_2304;
        p_ZL17encoder_phase_acc_1_addr_1_reg_2617 <= zext_ln192_2_reg_2304;
        select_ln158_3_reg_2633 <= select_ln158_3_fu_1251_p3;
        select_ln158_5_reg_2639 <= select_ln158_5_fu_1267_p3;
        spike_delay_1_reg_2567 <= {{mul_ln136_1_fu_965_p2[23:8]}};
        spike_delay_4_reg_2607 <= {{mul_ln136_4_fu_1202_p2[23:8]}};
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001))) begin
        add_ln155_1_reg_2650 <= add_ln155_1_fu_1301_p2;
        add_ln155_4_reg_2679 <= add_ln155_4_fu_1362_p2;
        ap_predicate_pred1245_state6 <= (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_reg_2382 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1)));
        ap_predicate_pred1302_state6 <= (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_2_reg_2591 == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_reg_2391 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1)));
        ap_predicate_pred1364_state6 <= ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314 == 1'd1));
        ap_predicate_pred1413_state6 <= ((icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0));
        ap_predicate_pred2295_state6 <= (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314 == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1)));
        ap_predicate_pred2328_state6 <= (((icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603 == 1'd0)) | ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0)));
        ap_predicate_pred283_state6 <= ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314 == 1'd1));
        ch_2_reg_2277 <= ap_sig_allocacmp_ch_2;
        ch_2_reg_2277_pp0_iter1_reg <= ch_2_reg_2277;
        icmp_ln137_3_reg_2686 <= icmp_ln137_3_fu_1368_p2;
        icmp_ln137_5_reg_2690 <= icmp_ln137_5_fu_1372_p2;
        icmp_ln163_3_reg_2702 <= icmp_ln163_3_fu_1490_p2;
        icmp_ln163_5_reg_2706 <= icmp_ln163_5_fu_1499_p2;
        icmp_ln192_reg_2287 <= icmp_ln192_fu_601_p2;
        icmp_ln194_1_reg_2352 <= icmp_ln194_1_fu_657_p2;
        icmp_ln194_1_reg_2352_pp0_iter1_reg <= icmp_ln194_1_reg_2352;
        icmp_ln194_reg_2314 <= icmp_ln194_fu_639_p2;
        icmp_ln194_reg_2314_pp0_iter1_reg <= icmp_ln194_reg_2314;
        lshr_ln_reg_2297 <= {{ap_sig_allocacmp_ch_2[9:1]}};
        lshr_ln_reg_2297_pp0_iter1_reg <= lshr_ln_reg_2297;
        or_ln_reg_2347[9 : 1] <= or_ln_fu_645_p3[9 : 1];
        p_ZL17encoder_phase_acc_0_addr_reg_2335 <= zext_ln192_fu_607_p1;
        p_ZL17encoder_phase_acc_0_addr_reg_2335_pp0_iter1_reg <= p_ZL17encoder_phase_acc_0_addr_reg_2335;
        p_ZL17encoder_phase_acc_1_addr_reg_2341 <= zext_ln192_fu_607_p1;
        p_ZL17encoder_phase_acc_1_addr_reg_2341_pp0_iter1_reg <= p_ZL17encoder_phase_acc_1_addr_reg_2341;
        p_ZL22encoder_temporal_fired_0_addr_reg_2323 <= zext_ln192_fu_607_p1;
        p_ZL22encoder_temporal_fired_0_addr_reg_2323_pp0_iter1_reg <= p_ZL22encoder_temporal_fired_0_addr_reg_2323;
        p_ZL22encoder_temporal_fired_1_addr_reg_2329 <= zext_ln192_fu_607_p1;
        p_ZL22encoder_temporal_fired_1_addr_reg_2329_pp0_iter1_reg <= p_ZL22encoder_temporal_fired_1_addr_reg_2329;
        zext_ln137_reg_2267[31 : 0] <= zext_ln137_fu_589_p1[31 : 0];
        zext_ln192_2_reg_2304[8 : 0] <= zext_ln192_2_fu_631_p1[8 : 0];
        zext_ln192_reg_2291[9 : 0] <= zext_ln192_fu_607_p1[9 : 0];
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0))) begin
        add_ln155_3_reg_2549 <= add_ln155_3_fu_941_p2;
        add_ln155_5_reg_2556 <= add_ln155_5_fu_950_p2;
        icmp_ln110_4_reg_2779 <= icmp_ln110_4_fu_1883_p2;
        icmp_ln163_4_reg_2783 <= icmp_ln163_4_fu_1888_p2;
        p_ZL22encoder_temporal_fired_0_addr_1_reg_2461 <= zext_ln192_2_reg_2304;
        p_ZL22encoder_temporal_fired_0_load_2_reg_2511_pp0_iter1_reg <= p_ZL22encoder_temporal_fired_0_load_2_reg_2511;
        p_ZL22encoder_temporal_fired_1_addr_1_reg_2501 <= zext_ln192_2_reg_2304;
        p_ZL22encoder_temporal_fired_1_load_2_reg_2525_pp0_iter1_reg <= p_ZL22encoder_temporal_fired_1_load_2_reg_2525;
        spike_delay_2_reg_2481 <= {{mul_ln136_2_fu_785_p2[23:8]}};
        spike_delay_3_reg_2515 <= {{mul_ln136_3_fu_863_p2[23:8]}};
        spike_delay_5_reg_2529 <= {{mul_ln136_5_fu_887_p2[23:8]}};
        spike_delay_reg_2471 <= {{mul_ln136_fu_761_p2[23:8]}};
        spike_prob_1_reg_2466 <= {{mul_ln108_1_fu_737_p2[23:8]}};
        spike_prob_2_reg_2496 <= {{mul_ln108_2_fu_821_p2[23:8]}};
        spike_prob_3_reg_2539 <= {{mul_ln108_3_fu_905_p2[23:8]}};
        spike_prob_4_reg_2506 <= {{mul_ln108_4_fu_839_p2[23:8]}};
        spike_prob_5_reg_2544 <= {{mul_ln108_5_fu_923_p2[23:8]}};
        spike_prob_reg_2491 <= {{mul_ln108_fu_803_p2[23:8]}};
        tmp_16_reg_2787 <= {{ch_2_reg_2277_pp0_iter1_reg[8:1]}};
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001))) begin
        ap_predicate_pred1189_state3 <= ((latency_window_reset_1_read_reg_2179 == 1'd0) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred1267_state3 <= ((latency_window_reset_1_read_reg_2179 == 1'd0) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred287_state7 <= ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_reg_2663 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1));
        ap_predicate_pred340_state7 <= ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0));
        ap_predicate_pred372_state7 <= ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0));
        ap_predicate_pred792_state3 <= ((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred844_state3 <= ((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred884_state3 <= ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln192_reg_2287 == 1'd1));
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001))) begin
        ap_predicate_pred1357_state5 <= ((icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1));
        ap_predicate_pred2260_state5 <= (((p_ZL22encoder_temporal_fired_0_load_2_reg_2511 == 1'd0) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)) | ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)));
        ap_predicate_pred2265_state5 <= (((icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_2_reg_2525 == 1'd0)) | ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)));
        ap_predicate_pred283_state5 <= ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314 == 1'd1));
        ap_predicate_pred903_state5 <= ((icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1));
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001))) begin
        ap_predicate_pred2187_state4 <= (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_0_load_reg_2382 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1)));
        ap_predicate_pred2197_state4 <= (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_reg_2391 == 1'd0) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1)));
        ap_predicate_pred807_state4 <= ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred811_state4 <= ((icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred911_state4 <= ((config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
        ap_predicate_pred916_state4 <= ((config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314 == 1'd1) & (icmp_ln192_reg_2287 == 1'd1));
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4))) begin
        icmp_ln110_3_reg_2694 <= icmp_ln110_3_fu_1422_p2;
        icmp_ln110_5_reg_2698 <= icmp_ln110_5_fu_1485_p2;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1))) begin
        icmp_ln137_1_reg_2710 <= icmp_ln137_1_fu_1508_p2;
        icmp_ln137_4_reg_2760 <= icmp_ln137_4_fu_1644_p2;
        icmp_ln163_1_reg_2727 <= icmp_ln163_1_fu_1534_p2;
        icmp_ln163_2_reg_2756 <= icmp_ln163_2_fu_1639_p2;
        p_ZL17encoder_phase_acc_0_addr_2_reg_2449[8 : 1] <= zext_ln192_3_fu_694_p1[8 : 1];
        p_ZL17encoder_phase_acc_1_addr_2_reg_2455[8 : 1] <= zext_ln192_3_fu_694_p1[8 : 1];
        p_ZL22encoder_temporal_fired_0_addr_2_reg_2437[8 : 1] <= zext_ln192_3_fu_694_p1[8 : 1];
        p_ZL22encoder_temporal_fired_1_addr_2_reg_2443[8 : 1] <= zext_ln192_3_fu_694_p1[8 : 1];
        p_ZL22encoder_temporal_fired_1_load_reg_2391_pp0_iter1_reg <= p_ZL22encoder_temporal_fired_1_load_reg_2391;
        select_ln158_1_reg_2722 <= select_ln158_1_fu_1526_p3;
        select_ln158_2_reg_2751 <= select_ln158_2_fu_1631_p3;
        select_ln158_4_reg_2764 <= select_ln158_4_fu_1656_p3;
        trunc_ln203_reg_2735 <= trunc_ln203_fu_1539_p1;
        zext_ln192_3_reg_2410[9 : 1] <= zext_ln192_3_fu_694_p1[9 : 1];
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage1_11001_grp0))) begin
        input_reg_2361 <= p_ZL13encoder_frame_0_q0;
        off_val_1_reg_2430 <= off_val_1_fu_726_p3;
        off_val_reg_2375 <= off_val_fu_686_p3;
        on_val_1_reg_2423 <= on_val_1_fu_718_p3;
        on_val_reg_2368 <= on_val_fu_678_p3;
        value_8_reg_2416 <= p_ZL13encoder_frame_1_q0;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1))) begin
        p_ZL17encoder_phase_acc_0_load_reg_2400 <= p_ZL17encoder_phase_acc_0_q0;
        p_ZL17encoder_phase_acc_1_load_reg_2405 <= p_ZL17encoder_phase_acc_1_q0;
        p_ZL22encoder_temporal_fired_0_load_reg_2382 <= p_ZL22encoder_temporal_fired_0_q0;
        p_ZL22encoder_temporal_fired_1_load_reg_2391 <= p_ZL22encoder_temporal_fired_1_q0;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0))) begin
        p_ZL22encoder_temporal_fired_0_load_1_reg_2563 <= p_ZL22encoder_temporal_fired_0_q1;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0))) begin
        p_ZL22encoder_temporal_fired_0_load_2_reg_2511 <= p_ZL22encoder_temporal_fired_0_q0;
        p_ZL22encoder_temporal_fired_1_load_2_reg_2525 <= p_ZL22encoder_temporal_fired_1_q0;
        p_ZL22encoder_temporal_start_0_load_reg_2476 <= p_ZL22encoder_temporal_start_0_q0;
        p_ZL22encoder_temporal_start_1_load_reg_2486 <= p_ZL22encoder_temporal_start_1_q0;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_11001_grp3))) begin
        p_ZL22encoder_temporal_fired_1_load_1_reg_2603 <= p_ZL22encoder_temporal_fired_1_q1;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3))) begin
        p_ZL22encoder_temporal_fired_1_load_1_reg_2603_pp0_iter1_reg <= p_ZL22encoder_temporal_fired_1_load_1_reg_2603;
    end
end

always @ (posedge ap_clk) begin
    if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1))) begin
        tmp_12_reg_2714 <= encoder_spikes_full_n;
        tmp_8_reg_2731 <= encoder_spikes_full_n;
        tmp_9_reg_2718 <= encoder_spikes_full_n;
    end
end

always @ (posedge ap_clk) begin
    if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3))) begin
        tmp_19_reg_2805 <= encoder_spikes_full_n;
        tmp_21_reg_2801 <= encoder_spikes_full_n;
        tmp_24_reg_2797 <= encoder_spikes_full_n;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (icmp_ln192_reg_2287 == 1'd0) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone))) begin
        ap_condition_exit_pp0_iter0_stage3 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter0_stage3 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (icmp_ln192_reg_2287 == 1'd0) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
        ap_condition_exit_pp0_iter1_stage0 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter1_stage0 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_loop_exit_ready_pp0_iter1_reg == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
        ap_done_int = 1'b1;
    end else begin
        ap_done_int = ap_done_reg;
    end
end

always @ (*) begin
    if ((1'b1 == ap_CS_fsm_pp0_stage0)) begin
        ap_enable_reg_pp0_iter0 = ap_start_int;
    end else begin
        ap_enable_reg_pp0_iter0 = ap_enable_reg_pp0_iter0_reg;
    end
end

always @ (*) begin
    if (((ap_idle_pp0 == 1'b1) & (ap_start_int == 1'b0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_idle = 1'b1;
    end else begin
        ap_idle = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter2 == 1'b0) & (ap_enable_reg_pp0_iter1 == 1'b0) & (ap_enable_reg_pp0_iter0 == 1'b0))) begin
        ap_idle_pp0 = 1'b1;
    end else begin
        ap_idle_pp0 = 1'b0;
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter0 == 1'b0)) begin
        ap_idle_pp0_0to0 = 1'b1;
    end else begin
        ap_idle_pp0_0to0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone))) begin
        ap_ready_int = 1'b1;
    end else begin
        ap_ready_int = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0) & (ap_loop_init == 1'b1))) begin
        ap_sig_allocacmp_ch_2 = 10'd0;
    end else begin
        ap_sig_allocacmp_ch_2 = ch_fu_156;
    end
end

always @ (*) begin
    if ((((icmp_ln163_3_reg_2702 == 1'd0) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp3)) | ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_8_reg_2731 == 1'd1) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((icmp_ln110_3_reg_2694 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp3)) | ((config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_9_reg_2718 == 1'd1) & (icmp_ln110_1_reg_2577 
    == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_reg_2663 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln110_2_reg_2599 == 1'd1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) 
    & (1'b0 == ap_block_pp0_stage2_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (icmp_ln110_reg_2595 == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_5_reg_2706 == 1'd0) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln110_5_reg_2698 == 1'd1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val 
    == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_19_reg_2805 == 1'd1) & (icmp_ln163_4_reg_2783 == 1'd0) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_21_reg_2801 == 1'd1) & (icmp_ln110_4_reg_2779 == 1'd1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 
    == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_2_reg_2525_pp0_iter1_reg == 1'd0)))) | ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4) & (((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (icmp_ln137_4_reg_2760 == 1'd0)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603_pp0_iter1_reg == 1'd0) & (icmp_ln137_4_reg_2760 == 1'd0)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp3) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln137_3_reg_2686 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)) 
    | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln137_3_reg_2686 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_2_reg_2511_pp0_iter1_reg == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_reg_2391_pp0_iter1_reg == 1'd0) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((icmp_ln137_1_fu_1508_p2 == 1'd0) 
    & (latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((icmp_ln137_1_fu_1508_p2 == 1'd0) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_reg_2382 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg 
    == 1'd1)))))) begin
        encoder_spike_counter_o = grp_fu_575_p2;
    end else begin
        encoder_spike_counter_o = encoder_spike_counter_i;
    end
end

always @ (*) begin
    if ((((icmp_ln163_3_reg_2702 == 1'd0) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_8_reg_2731 == 1'd1) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((icmp_ln110_3_reg_2694 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_9_reg_2718 == 1'd1) 
    & (icmp_ln110_1_reg_2577 == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_reg_2663 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln110_2_reg_2599 == 1'd1) & (icmp_ln194_reg_2314_pp0_iter1_reg 
    == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (icmp_ln110_reg_2595 == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_5_reg_2706 == 1'd0) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln110_5_reg_2698 == 1'd1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg 
    == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_19_reg_2805 == 1'd1) & (icmp_ln163_4_reg_2783 == 1'd0) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_21_reg_2801 == 1'd1) & (icmp_ln110_4_reg_2779 == 1'd1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val 
    == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_2_reg_2525_pp0_iter1_reg == 1'd0)))) | ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4) & (((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (icmp_ln137_4_reg_2760 == 1'd0)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603_pp0_iter1_reg == 1'd0) & (icmp_ln137_4_reg_2760 == 1'd0)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln137_3_reg_2686 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 
    1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln137_3_reg_2686 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_2_reg_2511_pp0_iter1_reg == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_reg_2391_pp0_iter1_reg == 1'd0) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) 
    & (1'b0 == ap_block_pp0_stage1_11001_grp1) & (((icmp_ln137_1_fu_1508_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((icmp_ln137_1_fu_1508_p2 == 1'd0) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) 
    & (p_ZL22encoder_temporal_fired_0_load_reg_2382 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))))) begin
        encoder_spike_counter_o_ap_vld = 1'b1;
    end else begin
        encoder_spike_counter_o_ap_vld = 1'b0;
    end
end

always @ (*) begin
    if ((((ap_predicate_op543_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp3)) | ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_8_reg_2731 == 1'd1) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((ap_predicate_op533_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp3)) | ((config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_9_reg_2718 == 1'd1) & (icmp_ln110_1_reg_2577 == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((ap_predicate_op523_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp3)) 
    | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_reg_2663 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln110_2_reg_2599 == 1'd1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & 
    (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (icmp_ln110_reg_2595 == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_5_reg_2706 == 1'd0) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln110_5_reg_2698 == 1'd1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_19_reg_2805 == 1'd1) & (icmp_ln163_4_reg_2783 == 1'd0) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 
    == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_21_reg_2801 == 1'd1) & (icmp_ln110_4_reg_2779 == 1'd1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4)) | ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_grp4) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_2_reg_2525_pp0_iter1_reg == 1'd0)))) | ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) 
    & (1'b0 == ap_block_pp0_stage0_grp4) & (((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (icmp_ln137_4_reg_2760 == 1'd0)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603_pp0_iter1_reg == 1'd0) & (icmp_ln137_4_reg_2760 == 1'd0)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2) & (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_12_reg_2714 == 1'd1) & (icmp_ln137_1_reg_2710 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_12_reg_2714 == 1'd1) & (icmp_ln137_1_reg_2710 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 
    == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp2) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_reg_2391_pp0_iter1_reg == 1'd0) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 
    == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_reg_2382 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))))) begin
        encoder_spikes_blk_n = encoder_spikes_full_n;
    end else begin
        encoder_spikes_blk_n = 1'b1;
    end
end

always @ (*) begin
    if (((ap_predicate_op597_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_01001_grp4))) begin
        encoder_spikes_din = sext_ln92_15_fu_2129_p1;
    end else if (((ap_predicate_op587_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_01001_grp4))) begin
        encoder_spikes_din = sext_ln92_16_fu_2103_p1;
    end else if (((ap_predicate_op577_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_01001_grp4))) begin
        encoder_spikes_din = sext_ln92_17_fu_2077_p1;
    end else if (((ap_predicate_op567_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_01001_grp4))) begin
        encoder_spikes_din = sext_ln92_11_fu_2051_p1;
    end else if (((ap_predicate_op559_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_01001_grp4))) begin
        encoder_spikes_din = sext_ln92_12_fu_2025_p1;
    end else if (((ap_predicate_op551_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_01001_grp4))) begin
        encoder_spikes_din = sext_ln92_14_fu_1999_p1;
    end else if (((ap_predicate_op543_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_01001_grp3))) begin
        encoder_spikes_din = sext_ln92_9_fu_1973_p1;
    end else if (((ap_predicate_op533_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_01001_grp3))) begin
        encoder_spikes_din = sext_ln92_10_fu_1947_p1;
    end else if (((ap_predicate_op523_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_01001_grp3))) begin
        encoder_spikes_din = sext_ln92_13_fu_1921_p1;
    end else if (((ap_predicate_op484_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_01001_grp2))) begin
        encoder_spikes_din = sext_ln92_6_fu_1807_p1;
    end else if (((ap_predicate_op471_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_01001_grp2))) begin
        encoder_spikes_din = sext_ln92_7_fu_1776_p1;
    end else if (((ap_predicate_op461_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_01001_grp2))) begin
        encoder_spikes_din = sext_ln92_8_fu_1750_p1;
    end else if (((ap_predicate_op448_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_01001_grp2))) begin
        encoder_spikes_din = sext_ln92_2_fu_1719_p1;
    end else if (((ap_predicate_op440_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_01001_grp2))) begin
        encoder_spikes_din = sext_ln92_3_fu_1695_p1;
    end else if (((ap_predicate_op435_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_01001_grp2))) begin
        encoder_spikes_din = sext_ln92_5_fu_1677_p1;
    end else if (((ap_predicate_op413_write_state6 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_01001_grp1))) begin
        encoder_spikes_din = sext_ln92_fu_1612_p1;
    end else if (((ap_predicate_op402_write_state6 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_01001_grp1))) begin
        encoder_spikes_din = sext_ln92_1_fu_1585_p1;
    end else if (((ap_predicate_op388_write_state6 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_01001_grp1))) begin
        encoder_spikes_din = sext_ln92_4_fu_1558_p1;
    end else begin
        encoder_spikes_din = 'bx;
    end
end

always @ (*) begin
    if ((((ap_predicate_op543_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((ap_predicate_op533_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((ap_predicate_op484_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((ap_predicate_op471_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((ap_predicate_op461_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((ap_predicate_op448_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((ap_predicate_op440_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) 
    & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((ap_predicate_op435_write_state7 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_11001_grp2)) | ((ap_predicate_op523_write_state8 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((ap_predicate_op413_write_state6 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_predicate_op402_write_state6 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_predicate_op388_write_state6 == 1'b1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_predicate_op597_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) 
    | ((ap_predicate_op587_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((ap_predicate_op577_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((ap_predicate_op567_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((ap_predicate_op559_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)) | ((ap_predicate_op551_write_state9 == 1'b1) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001_grp4)))) begin
        encoder_spikes_write = 1'b1;
    end else begin
        encoder_spikes_write = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001))) begin
        p_ZL13encoder_frame_0_ce0_local = 1'b1;
    end else begin
        p_ZL13encoder_frame_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001))) begin
        p_ZL13encoder_frame_1_ce0_local = 1'b1;
    end else begin
        p_ZL13encoder_frame_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0))) begin
        p_ZL17encoder_phase_acc_0_address0_local = zext_ln192_2_reg_2304;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL17encoder_phase_acc_0_address0_local = zext_ln192_3_fu_694_p1;
    end else if (((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL17encoder_phase_acc_0_address0_local = zext_ln192_fu_607_p1;
    end else begin
        p_ZL17encoder_phase_acc_0_address0_local = 'bx;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred287_state7 == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1)))) begin
        p_ZL17encoder_phase_acc_0_address1_local = p_ZL17encoder_phase_acc_0_addr_reg_2335_pp0_iter1_reg;
    end else if ((((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1364_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1)))) begin
        p_ZL17encoder_phase_acc_0_address1_local = p_ZL17encoder_phase_acc_0_addr_1_reg_2581;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL17encoder_phase_acc_0_address1_local = p_ZL17encoder_phase_acc_0_addr_2_reg_2449;
    end else begin
        p_ZL17encoder_phase_acc_0_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL17encoder_phase_acc_0_ce0_local = 1'b1;
    end else begin
        p_ZL17encoder_phase_acc_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred287_state7 == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1364_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 
    == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)))) begin
        p_ZL17encoder_phase_acc_0_ce1_local = 1'b1;
    end else begin
        p_ZL17encoder_phase_acc_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred287_state7 == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
        p_ZL17encoder_phase_acc_0_d1_local = sub_ln165_fu_1787_p2;
    end else if (((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
        p_ZL17encoder_phase_acc_0_d1_local = sub_ln165_1_fu_1730_p2;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL17encoder_phase_acc_0_d1_local = select_ln158_reg_2657;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1364_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL17encoder_phase_acc_0_d1_local = select_ln158_1_fu_1526_p3;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL17encoder_phase_acc_0_d1_local = sub_ln165_3_fu_1494_p2;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0))) begin
        p_ZL17encoder_phase_acc_0_d1_local = select_ln158_3_fu_1251_p3;
    end else begin
        p_ZL17encoder_phase_acc_0_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln163_1_reg_2727 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_predicate_pred811_state4 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((icmp_ln163_3_fu_1490_p2 == 1'd0) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred287_state7 == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 
    == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1364_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL17encoder_phase_acc_0_we1_local = 1'b1;
    end else begin
        p_ZL17encoder_phase_acc_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0))) begin
        p_ZL17encoder_phase_acc_1_address0_local = zext_ln192_2_reg_2304;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL17encoder_phase_acc_1_address0_local = zext_ln192_3_fu_694_p1;
    end else if (((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL17encoder_phase_acc_1_address0_local = zext_ln192_fu_607_p1;
    end else begin
        p_ZL17encoder_phase_acc_1_address0_local = 'bx;
    end
end

always @ (*) begin
    if ((((icmp_ln163_4_fu_1888_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1413_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1)))) begin
        p_ZL17encoder_phase_acc_1_address1_local = p_ZL17encoder_phase_acc_1_addr_1_reg_2617;
    end else if ((((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1)))) begin
        p_ZL17encoder_phase_acc_1_address1_local = p_ZL17encoder_phase_acc_1_addr_reg_2341_pp0_iter1_reg;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL17encoder_phase_acc_1_address1_local = p_ZL17encoder_phase_acc_1_addr_2_reg_2455;
    end else begin
        p_ZL17encoder_phase_acc_1_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL17encoder_phase_acc_1_ce0_local = 1'b1;
    end else begin
        p_ZL17encoder_phase_acc_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((icmp_ln163_4_fu_1888_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1413_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 
    == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)))) begin
        p_ZL17encoder_phase_acc_1_ce1_local = 1'b1;
    end else begin
        p_ZL17encoder_phase_acc_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln163_4_fu_1888_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
        p_ZL17encoder_phase_acc_1_d1_local = sub_ln165_4_fu_1892_p2;
    end else if (((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
        p_ZL17encoder_phase_acc_1_d1_local = sub_ln165_2_fu_1818_p2;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1413_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL17encoder_phase_acc_1_d1_local = select_ln158_4_fu_1656_p3;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL17encoder_phase_acc_1_d1_local = select_ln158_2_fu_1631_p3;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL17encoder_phase_acc_1_d1_local = sub_ln165_5_fu_1503_p2;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0))) begin
        p_ZL17encoder_phase_acc_1_d1_local = select_ln158_5_fu_1267_p3;
    end else begin
        p_ZL17encoder_phase_acc_1_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_predicate_pred811_state4 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((icmp_ln163_4_fu_1888_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((icmp_ln163_5_fu_1499_p2 == 1'd0) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (ap_enable_reg_pp0_iter1 
    == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1413_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred283_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL17encoder_phase_acc_1_we1_local = 1'b1;
    end else begin
        p_ZL17encoder_phase_acc_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_fired_0_address0_local = zext_ln192_3_fu_694_p1;
    end else if (((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL22encoder_temporal_fired_0_address0_local = zext_ln192_fu_607_p1;
    end else begin
        p_ZL22encoder_temporal_fired_0_address0_local = 'bx;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1245_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_fired_0_address1_local = p_ZL22encoder_temporal_fired_0_addr_reg_2323_pp0_iter1_reg;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((icmp_ln137_1_fu_1508_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((icmp_ln137_1_fu_1508_p2 == 1'd0) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1))))) begin
        p_ZL22encoder_temporal_fired_0_address1_local = p_ZL22encoder_temporal_fired_0_addr_1_reg_2461;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL22encoder_temporal_fired_0_address1_local = p_ZL22encoder_temporal_fired_0_addr_2_reg_2437;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
        p_ZL22encoder_temporal_fired_0_address1_local = p_ZL22encoder_temporal_fired_0_addr_reg_2323;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred844_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred1189_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)))) begin
        p_ZL22encoder_temporal_fired_0_address1_local = zext_ln192_2_reg_2304;
    end else begin
        p_ZL22encoder_temporal_fired_0_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL22encoder_temporal_fired_0_ce0_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_fired_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred844_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred1189_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1) & (((icmp_ln137_1_fu_1508_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 
    4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((icmp_ln137_1_fu_1508_p2 == 1'd0) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1245_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)))) begin
        p_ZL22encoder_temporal_fired_0_ce1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_fired_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((icmp_ln137_1_fu_1508_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((icmp_ln137_1_fu_1508_p2 == 1'd0) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1245_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL22encoder_temporal_fired_0_d1_local = 1'd1;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred844_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)))) begin
        p_ZL22encoder_temporal_fired_0_d1_local = 1'd0;
    end else begin
        p_ZL22encoder_temporal_fired_0_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_predicate_pred807_state4 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred844_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1) & (((icmp_ln137_1_fu_1508_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((icmp_ln137_1_fu_1508_p2 == 1'd0) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val 
    == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1245_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001) & (((icmp_ln137_3_fu_1368_p2 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_2_reg_2511 == 1'd0) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)) | ((icmp_ln137_3_fu_1368_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)))))) begin
        p_ZL22encoder_temporal_fired_0_we1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_fired_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_fired_1_address0_local = zext_ln192_3_fu_694_p1;
    end else if (((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL22encoder_temporal_fired_1_address0_local = zext_ln192_fu_607_p1;
    end else begin
        p_ZL22encoder_temporal_fired_1_address0_local = 'bx;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((icmp_ln137_4_fu_1644_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0)) | ((icmp_ln137_4_fu_1644_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603 == 1'd0))))) begin
        p_ZL22encoder_temporal_fired_1_address1_local = p_ZL22encoder_temporal_fired_1_addr_1_reg_2501;
    end else if (((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1302_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_fired_1_address1_local = p_ZL22encoder_temporal_fired_1_addr_reg_2329_pp0_iter1_reg;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp3)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL22encoder_temporal_fired_1_address1_local = p_ZL22encoder_temporal_fired_1_addr_2_reg_2443;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred884_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred1267_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)))) begin
        p_ZL22encoder_temporal_fired_1_address1_local = zext_ln192_2_reg_2304;
    end else if (((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
        p_ZL22encoder_temporal_fired_1_address1_local = p_ZL22encoder_temporal_fired_1_addr_reg_2329;
    end else begin
        p_ZL22encoder_temporal_fired_1_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL22encoder_temporal_fired_1_ce0_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_fired_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred884_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred1267_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1) & (((icmp_ln137_4_fu_1644_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) 
    & (config_two_neuron_enable_val == 1'd0)) | ((icmp_ln137_4_fu_1644_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603 == 1'd0)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1302_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)))) begin
        p_ZL22encoder_temporal_fired_1_ce1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_fired_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if ((((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp1) & (((icmp_ln137_4_fu_1644_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0)) | ((icmp_ln137_4_fu_1644_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603 == 1'd0)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1302_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL22encoder_temporal_fired_1_d1_local = 1'd1;
    end else if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_grp3)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred884_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_grp0)))) begin
        p_ZL22encoder_temporal_fired_1_d1_local = 1'd0;
    end else begin
        p_ZL22encoder_temporal_fired_1_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_predicate_pred807_state4 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_11001_grp3)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred884_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_predicate_pred792_state3 == 1'b1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_11001_grp1) & (((icmp_ln137_4_fu_1644_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0)) | ((icmp_ln137_4_fu_1644_p2 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val 
    == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603 == 1'd0)))) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (ap_predicate_pred1302_state6 == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)) | ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001) & (((icmp_ln137_5_fu_1372_p2 == 1'd0) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_2_reg_2525 == 1'd0)) | ((icmp_ln137_5_fu_1372_p2 == 1'd0) & (latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)))))) begin
        p_ZL22encoder_temporal_fired_1_we1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_fired_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter0_reg == 1'b1)) begin
        if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp0))) begin
            p_ZL22encoder_temporal_start_0_address0_local = zext_ln192_2_reg_2304;
        end else if (((1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
            p_ZL22encoder_temporal_start_0_address0_local = zext_ln192_3_reg_2410;
        end else if (((1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp0))) begin
            p_ZL22encoder_temporal_start_0_address0_local = zext_ln192_reg_2291;
        end else begin
            p_ZL22encoder_temporal_start_0_address0_local = 'bx;
        end
    end else begin
        p_ZL22encoder_temporal_start_0_address0_local = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_start_0_address1_local = zext_ln192_3_fu_694_p1;
    end else if (((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL22encoder_temporal_start_0_address1_local = zext_ln192_fu_607_p1;
    end else if (((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL22encoder_temporal_start_0_address1_local = zext_ln192_2_fu_631_p1;
    end else begin
        p_ZL22encoder_temporal_start_0_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage1_11001_grp0)))) begin
        p_ZL22encoder_temporal_start_0_ce0_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_start_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL22encoder_temporal_start_0_ce1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_start_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_start_0_d1_local = time_read_reg_2223;
    end else if ((((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)) | ((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL22encoder_temporal_start_0_d1_local = time_r;
    end else begin
        p_ZL22encoder_temporal_start_0_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (icmp_ln192_reg_2287 == 1'd1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL22encoder_temporal_start_0_we1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_start_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter0_reg == 1'b1)) begin
        if (((1'b1 == ap_CS_fsm_pp0_stage3) & (1'b0 == ap_block_pp0_stage3_grp0))) begin
            p_ZL22encoder_temporal_start_1_address0_local = zext_ln192_2_reg_2304;
        end else if (((1'b1 == ap_CS_fsm_pp0_stage2) & (1'b0 == ap_block_pp0_stage2_grp0))) begin
            p_ZL22encoder_temporal_start_1_address0_local = zext_ln192_3_reg_2410;
        end else if (((1'b1 == ap_CS_fsm_pp0_stage1) & (1'b0 == ap_block_pp0_stage1_grp0))) begin
            p_ZL22encoder_temporal_start_1_address0_local = zext_ln192_reg_2291;
        end else begin
            p_ZL22encoder_temporal_start_1_address0_local = 'bx;
        end
    end else begin
        p_ZL22encoder_temporal_start_1_address0_local = 'bx;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_start_1_address1_local = zext_ln192_3_fu_694_p1;
    end else if (((icmp_ln194_1_fu_657_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL22encoder_temporal_start_1_address1_local = zext_ln192_2_fu_631_p1;
    end else if (((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0))) begin
        p_ZL22encoder_temporal_start_1_address1_local = zext_ln192_fu_607_p1;
    end else begin
        p_ZL22encoder_temporal_start_1_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b1 == ap_CS_fsm_pp0_stage3) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage3_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage3_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage2) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage2_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage2_11001_grp0)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_subdone_grp0_done_reg) & (1'b0 == ap_block_pp0_stage1_11001_grp0)))) begin
        p_ZL22encoder_temporal_start_1_ce0_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_start_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((icmp_ln194_1_fu_657_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL22encoder_temporal_start_1_ce1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_start_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_pp0_stage1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_grp1))) begin
        p_ZL22encoder_temporal_start_1_d1_local = time_read_reg_2223;
    end else if ((((icmp_ln194_1_fu_657_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)) | ((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0)))) begin
        p_ZL22encoder_temporal_start_1_d1_local = time_r;
    end else begin
        p_ZL22encoder_temporal_start_1_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((icmp_ln194_1_fu_657_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd0) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((icmp_ln194_fu_639_p2 == 1'd1) & (icmp_ln192_fu_601_p2 == 1'd1) & (config_encoding_type_val_read_read_fu_202_p2 == 4'd2) & (config_two_neuron_enable_val_read_read_fu_196_p2 == 1'd1) & (latency_window_reset_1_read_read_fu_178_p2 == 1'd1) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (1'b0 == ap_block_pp0_stage0_11001)) | ((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (icmp_ln192_reg_2287 == 1'd1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_11001_grp1)))) begin
        p_ZL22encoder_temporal_start_1_we1_local = 1'b1;
    end else begin
        p_ZL22encoder_temporal_start_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    case (ap_CS_fsm)
        ap_ST_fsm_pp0_stage0 : begin
            if (((ap_idle_pp0_0to0 == 1'b1) & (1'b1 == ap_condition_exit_pp0_iter1_stage0))) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage0;
            end else if (((ap_idle_pp0 == 1'b0) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage1;
            end else begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage0;
            end
        end
        ap_ST_fsm_pp0_stage1 : begin
            if ((1'b0 == ap_block_pp0_stage1_subdone)) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage2;
            end else begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage1;
            end
        end
        ap_ST_fsm_pp0_stage2 : begin
            if ((1'b0 == ap_block_pp0_stage2_subdone)) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage3;
            end else begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage2;
            end
        end
        ap_ST_fsm_pp0_stage3 : begin
            if ((1'b0 == ap_block_pp0_stage3_subdone)) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage0;
            end else begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage3;
            end
        end
        default : begin
            ap_NS_fsm = 'bx;
        end
    endcase
end

assign add_ln137_1_fu_1292_p2 = (zext_ln137_3_fu_1285_p1 + zext_ln137_4_fu_1289_p1);

assign add_ln137_2_fu_1068_p2 = (zext_ln137_5_fu_1062_p1 + zext_ln137_6_fu_1065_p1);

assign add_ln137_3_fu_1224_p2 = (zext_ln137_7_fu_1217_p1 + zext_ln137_8_fu_1221_p1);

assign add_ln137_4_fu_1353_p2 = (zext_ln137_9_fu_1346_p1 + zext_ln137_10_fu_1350_p1);

assign add_ln137_5_fu_1237_p2 = (zext_ln137_11_fu_1230_p1 + zext_ln137_12_fu_1234_p1);

assign add_ln137_fu_1051_p2 = (zext_ln137_1_fu_1045_p1 + zext_ln137_2_fu_1048_p1);

assign add_ln155_1_fu_1301_p2 = (p_ZL17encoder_phase_acc_0_q0 + zext_ln154_1_fu_1298_p1);

assign add_ln155_2_fu_1341_p2 = (p_ZL17encoder_phase_acc_1_load_reg_2405 + zext_ln154_2_fu_1338_p1);

assign add_ln155_3_fu_941_p2 = (p_ZL17encoder_phase_acc_0_q0 + zext_ln154_3_fu_938_p1);

assign add_ln155_4_fu_1362_p2 = (p_ZL17encoder_phase_acc_1_q0 + zext_ln154_4_fu_1359_p1);

assign add_ln155_5_fu_950_p2 = (p_ZL17encoder_phase_acc_1_q0 + zext_ln154_5_fu_947_p1);

assign add_ln155_fu_1310_p2 = (p_ZL17encoder_phase_acc_0_load_reg_2400 + zext_ln154_fu_1307_p1);

assign ap_CS_fsm_pp0_stage0 = ap_CS_fsm[32'd0];

assign ap_CS_fsm_pp0_stage1 = ap_CS_fsm[32'd1];

assign ap_CS_fsm_pp0_stage2 = ap_CS_fsm[32'd2];

assign ap_CS_fsm_pp0_stage3 = ap_CS_fsm[32'd3];

assign ap_block_pp0_stage0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage0_01001_grp4 = ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_block_state9_pp0_stage0_iter2_grp4));
end

always @ (*) begin
    ap_block_pp0_stage0_11001 = ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_block_state9_pp0_stage0_iter2_grp4));
end

assign ap_block_pp0_stage0_11001_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage0_11001_grp4 = ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_block_state9_pp0_stage0_iter2_grp4));
end

assign ap_block_pp0_stage0_grp0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_grp4 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage0_subdone = ((ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_block_state9_pp0_stage0_iter2_grp4));
end

assign ap_block_pp0_stage0_subdone_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage1_01001_grp1 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state6_pp0_stage1_iter1_grp1));
end

always @ (*) begin
    ap_block_pp0_stage1_11001 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state6_pp0_stage1_iter1_grp1));
end

assign ap_block_pp0_stage1_11001_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage1_11001_grp1 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state6_pp0_stage1_iter1_grp1));
end

assign ap_block_pp0_stage1_grp0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage1_grp1 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage1_subdone = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state6_pp0_stage1_iter1_grp1));
end

assign ap_block_pp0_stage1_subdone_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage2_01001_grp2 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state7_pp0_stage2_iter1_grp2));
end

always @ (*) begin
    ap_block_pp0_stage2_11001 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state7_pp0_stage2_iter1_grp2));
end

assign ap_block_pp0_stage2_11001_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage2_11001_grp2 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state7_pp0_stage2_iter1_grp2));
end

assign ap_block_pp0_stage2_grp0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage2_grp2 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage2_subdone = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state7_pp0_stage2_iter1_grp2));
end

assign ap_block_pp0_stage2_subdone_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage3_01001_grp3 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state8_pp0_stage3_iter1_grp3));
end

always @ (*) begin
    ap_block_pp0_stage3_11001 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state8_pp0_stage3_iter1_grp3));
end

assign ap_block_pp0_stage3_11001_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage3_11001_grp3 = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state8_pp0_stage3_iter1_grp3));
end

assign ap_block_pp0_stage3_grp0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage3_grp3 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_pp0_stage3_subdone = ((ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_block_state8_pp0_stage3_iter1_grp3));
end

assign ap_block_pp0_stage3_subdone_grp0 = ~(1'b1 == 1'b1);

always @ (*) begin
    ap_block_state6_pp0_stage1_iter1_grp1 = (((ap_predicate_op413_write_state6 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op402_write_state6 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op388_write_state6 == 1'b1) & (encoder_spikes_full_n == 1'b0)));
end

always @ (*) begin
    ap_block_state7_pp0_stage2_iter1_grp2 = (((ap_predicate_op484_write_state7 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op471_write_state7 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op461_write_state7 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op448_write_state7 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op440_write_state7 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op435_write_state7 == 1'b1) & (encoder_spikes_full_n == 1'b0)));
end

always @ (*) begin
    ap_block_state8_pp0_stage3_iter1_grp3 = (((ap_predicate_op543_write_state8 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op533_write_state8 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op523_write_state8 == 1'b1) & (encoder_spikes_full_n == 1'b0)));
end

always @ (*) begin
    ap_block_state9_pp0_stage0_iter2_grp4 = (((encoder_spikes_full_n == 1'b0) & (ap_predicate_op567_write_state9 == 1'b1)) | ((encoder_spikes_full_n == 1'b0) & (ap_predicate_op559_write_state9 == 1'b1)) | ((encoder_spikes_full_n == 1'b0) & (ap_predicate_op551_write_state9 == 1'b1)) | ((ap_predicate_op597_write_state9 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op587_write_state9 == 1'b1) & (encoder_spikes_full_n == 1'b0)) | ((ap_predicate_op577_write_state9 == 1'b1) & (encoder_spikes_full_n == 1'b0)));
end

assign ap_done = ap_done_sig;

assign ap_enable_pp0 = (ap_idle_pp0 ^ 1'b1);

assign ap_loop_exit_ready = ap_condition_exit_pp0_iter0_stage3;

always @ (*) begin
    ap_predicate_op388_write_state6 = (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_reg_2587 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_reg_2382 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)));
end

always @ (*) begin
    ap_predicate_op402_write_state6 = ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1) & (icmp_ln110_reg_2595 == 1'd1));
end

always @ (*) begin
    ap_predicate_op413_write_state6 = ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_reg_2663 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1));
end

always @ (*) begin
    ap_predicate_op435_write_state7 = (((latency_window_reset_1 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_12_reg_2714 == 1'd1) & (icmp_ln137_1_reg_2710 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_12_reg_2714 == 1'd1) & (icmp_ln137_1_reg_2710 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_1_reg_2563 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)));
end

always @ (*) begin
    ap_predicate_op440_write_state7 = ((config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_9_reg_2718 == 1'd1) & (icmp_ln110_1_reg_2577 == 1'd1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1));
end

always @ (*) begin
    ap_predicate_op448_write_state7 = ((config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_8_reg_2731 == 1'd1) & (icmp_ln163_1_reg_2727 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1));
end

always @ (*) begin
    ap_predicate_op461_write_state7 = (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_reg_2391_pp0_iter1_reg == 1'd0) & (icmp_ln137_2_reg_2591 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1)));
end

always @ (*) begin
    ap_predicate_op471_write_state7 = ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln110_2_reg_2599 == 1'd1) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1));
end

always @ (*) begin
    ap_predicate_op484_write_state7 = ((grp_nbwritereq_fu_226_p3 == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_2_reg_2756 == 1'd0) & (icmp_ln194_reg_2314_pp0_iter1_reg == 1'd1));
end

always @ (*) begin
    ap_predicate_op523_write_state8 = (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln137_3_reg_2686 == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln137_3_reg_2686 == 1'd0) & (p_ZL22encoder_temporal_fired_0_load_2_reg_2511_pp0_iter1_reg == 1'd0) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1)));
end

always @ (*) begin
    ap_predicate_op533_write_state8 = ((icmp_ln110_3_reg_2694 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1));
end

always @ (*) begin
    ap_predicate_op543_write_state8 = ((icmp_ln163_3_reg_2702 == 1'd0) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1));
end

always @ (*) begin
    ap_predicate_op551_write_state9 = (((latency_window_reset_1 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (icmp_ln137_4_reg_2760 == 1'd0)) | ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd0) & (tmp_24_reg_2797 == 1'd1) & (p_ZL22encoder_temporal_fired_1_load_1_reg_2603_pp0_iter1_reg == 1'd0) & (icmp_ln137_4_reg_2760 == 1'd0)));
end

always @ (*) begin
    ap_predicate_op559_write_state9 = ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd0) & (tmp_21_reg_2801 == 1'd1) & (icmp_ln110_4_reg_2779 == 1'd1));
end

always @ (*) begin
    ap_predicate_op567_write_state9 = ((icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd0) & (tmp_19_reg_2805 == 1'd1) & (icmp_ln163_4_reg_2783 == 1'd0));
end

always @ (*) begin
    ap_predicate_op577_write_state9 = (((latency_window_reset_1 == 1'd1) & (grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0)) | ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd2) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln137_5_reg_2690 == 1'd0) & (p_ZL22encoder_temporal_fired_1_load_2_reg_2525_pp0_iter1_reg == 1'd0)));
end

always @ (*) begin
    ap_predicate_op587_write_state9 = ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd1) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln110_5_reg_2698 == 1'd1));
end

always @ (*) begin
    ap_predicate_op597_write_state9 = ((grp_nbwritereq_fu_226_p3 == 1'd1) & (icmp_ln194_1_reg_2352_pp0_iter1_reg == 1'd1) & (config_encoding_type_val == 4'd3) & (config_two_neuron_enable_val == 1'd1) & (icmp_ln163_5_reg_2706 == 1'd0));
end

assign ap_ready = ap_ready_sig;

assign ch_3_fu_1275_p2 = (ch_2_reg_2277 + 10'd2);

assign config_encoding_type_val_read_read_fu_202_p2 = config_encoding_type_val;

assign config_two_neuron_enable_val_read_read_fu_196_p2 = config_two_neuron_enable_val;

assign grp_fu_543_p4 = {{lfsr[15:1]}};

assign grp_fu_553_p3 = lfsr[32'd3];

assign grp_fu_561_p4 = {{lfsr[15:2]}};

assign grp_fu_575_p2 = (encoder_spike_counter_i + 32'd1);

assign grp_nbwritereq_fu_226_p3 = encoder_spikes_full_n;

assign icmp_ln110_1_fu_1040_p2 = ((random_1_fu_1026_p3 < spike_prob_1_reg_2466) ? 1'b1 : 1'b0);

assign icmp_ln110_2_fu_1188_p2 = ((random_2_fu_1172_p4 < spike_prob_2_reg_2496) ? 1'b1 : 1'b0);

assign icmp_ln110_3_fu_1422_p2 = ((random_3_fu_1414_p3 < spike_prob_3_reg_2539) ? 1'b1 : 1'b0);

assign icmp_ln110_4_fu_1883_p2 = ((random_4_fu_1869_p3 < spike_prob_4_reg_2506) ? 1'b1 : 1'b0);

assign icmp_ln110_5_fu_1485_p2 = ((random_5_fu_1469_p4 < spike_prob_5_reg_2544) ? 1'b1 : 1'b0);

assign icmp_ln110_fu_1125_p2 = ((random_fu_1117_p3 < spike_prob_reg_2491) ? 1'b1 : 1'b0);

assign icmp_ln137_1_fu_1508_p2 = ((add_ln137_1_reg_2645 > zext_ln137_reg_2267) ? 1'b1 : 1'b0);

assign icmp_ln137_2_fu_1074_p2 = ((add_ln137_2_fu_1068_p2 > zext_ln137_reg_2267) ? 1'b1 : 1'b0);

assign icmp_ln137_3_fu_1368_p2 = ((add_ln137_3_reg_2623 > zext_ln137_reg_2267) ? 1'b1 : 1'b0);

assign icmp_ln137_4_fu_1644_p2 = ((add_ln137_4_reg_2674 > zext_ln137_reg_2267) ? 1'b1 : 1'b0);

assign icmp_ln137_5_fu_1372_p2 = ((add_ln137_5_reg_2628 > zext_ln137_reg_2267) ? 1'b1 : 1'b0);

assign icmp_ln137_fu_1057_p2 = ((add_ln137_fu_1051_p2 > zext_ln137_reg_2267) ? 1'b1 : 1'b0);

assign icmp_ln158_1_fu_1518_p2 = ((add_ln155_1_reg_2650 > config_delta_decay_val) ? 1'b1 : 1'b0);

assign icmp_ln158_2_fu_1623_p2 = ((add_ln155_2_reg_2667 > config_delta_decay_val) ? 1'b1 : 1'b0);

assign icmp_ln158_3_fu_1243_p2 = ((add_ln155_3_reg_2549 > config_delta_decay_val) ? 1'b1 : 1'b0);

assign icmp_ln158_4_fu_1648_p2 = ((add_ln155_4_reg_2679 > config_delta_decay_val) ? 1'b1 : 1'b0);

assign icmp_ln158_5_fu_1259_p2 = ((add_ln155_5_reg_2556 > config_delta_decay_val) ? 1'b1 : 1'b0);

assign icmp_ln158_fu_1315_p2 = ((add_ln155_fu_1310_p2 > config_delta_decay_val) ? 1'b1 : 1'b0);

assign icmp_ln163_1_fu_1534_p2 = ((select_ln158_1_fu_1526_p3 < config_delta_threshold_val) ? 1'b1 : 1'b0);

assign icmp_ln163_2_fu_1639_p2 = ((select_ln158_2_fu_1631_p3 < config_delta_threshold_val) ? 1'b1 : 1'b0);

assign icmp_ln163_3_fu_1490_p2 = ((select_ln158_3_reg_2633 < config_delta_threshold_val) ? 1'b1 : 1'b0);

assign icmp_ln163_4_fu_1888_p2 = ((select_ln158_4_reg_2764 < config_delta_threshold_val) ? 1'b1 : 1'b0);

assign icmp_ln163_5_fu_1499_p2 = ((select_ln158_5_reg_2639 < config_delta_threshold_val) ? 1'b1 : 1'b0);

assign icmp_ln163_fu_1333_p2 = ((select_ln158_fu_1325_p3 < config_delta_threshold_val) ? 1'b1 : 1'b0);

assign icmp_ln192_fu_601_p2 = ((ap_sig_allocacmp_ch_2 < 10'd784) ? 1'b1 : 1'b0);

assign icmp_ln194_1_fu_657_p2 = ((zext_ln192_4_fu_653_p1 < config_num_channels_val) ? 1'b1 : 1'b0);

assign icmp_ln194_fu_639_p2 = ((zext_ln192_1_fu_617_p1 < config_num_channels_val) ? 1'b1 : 1'b0);

assign icmp_ln65_1_fu_703_p2 = ((p_ZL13encoder_frame_1_q0 > config_baseline_val) ? 1'b1 : 1'b0);

assign icmp_ln65_fu_663_p2 = ((p_ZL13encoder_frame_0_q0 > config_baseline_val) ? 1'b1 : 1'b0);

assign latency_window_reset_1_read_read_fu_178_p2 = latency_window_reset_1;

assign latency_window_reset_1_read_reg_2179 = latency_window_reset_1;

assign lshr_ln_fu_621_p4 = {{ap_sig_allocacmp_ch_2[9:1]}};

assign mul_ln108_1_fu_737_p0 = zext_ln108_cast_reg_2257;

assign mul_ln108_1_fu_737_p1 = mul_ln108_1_fu_737_p10;

assign mul_ln108_1_fu_737_p10 = input_reg_2361;

assign mul_ln108_2_fu_821_p0 = zext_ln108_cast_reg_2257;

assign mul_ln108_2_fu_821_p1 = mul_ln108_2_fu_821_p10;

assign mul_ln108_2_fu_821_p10 = off_val_reg_2375;

assign mul_ln108_3_fu_905_p0 = zext_ln108_cast_reg_2257;

assign mul_ln108_3_fu_905_p1 = mul_ln108_3_fu_905_p10;

assign mul_ln108_3_fu_905_p10 = on_val_1_reg_2423;

assign mul_ln108_4_fu_839_p0 = zext_ln108_cast_reg_2257;

assign mul_ln108_4_fu_839_p1 = mul_ln108_4_fu_839_p10;

assign mul_ln108_4_fu_839_p10 = value_8_reg_2416;

assign mul_ln108_5_fu_923_p0 = zext_ln108_cast_reg_2257;

assign mul_ln108_5_fu_923_p1 = mul_ln108_5_fu_923_p10;

assign mul_ln108_5_fu_923_p10 = off_val_1_reg_2430;

assign mul_ln108_fu_803_p0 = zext_ln108_cast_reg_2257;

assign mul_ln108_fu_803_p1 = mul_ln108_fu_803_p10;

assign mul_ln108_fu_803_p10 = on_val_reg_2368;

assign mul_ln136_1_fu_965_p0 = mul_ln136_1_fu_965_p00;

assign mul_ln136_1_fu_965_p00 = xor_ln136_1_fu_956_p2;

assign mul_ln136_1_fu_965_p1 = zext_ln137_13_cast_reg_2247;

assign mul_ln136_2_fu_785_p0 = mul_ln136_2_fu_785_p00;

assign mul_ln136_2_fu_785_p00 = xor_ln136_2_fu_776_p2;

assign mul_ln136_2_fu_785_p1 = zext_ln137_13_cast_reg_2247;

assign mul_ln136_3_fu_863_p0 = mul_ln136_3_fu_863_p00;

assign mul_ln136_3_fu_863_p00 = xor_ln136_3_fu_854_p2;

assign mul_ln136_3_fu_863_p1 = zext_ln137_13_cast_reg_2247;

assign mul_ln136_4_fu_1202_p0 = mul_ln136_4_fu_1202_p00;

assign mul_ln136_4_fu_1202_p00 = xor_ln136_4_fu_1193_p2;

assign mul_ln136_4_fu_1202_p1 = zext_ln137_13_cast_reg_2247;

assign mul_ln136_5_fu_887_p0 = mul_ln136_5_fu_887_p00;

assign mul_ln136_5_fu_887_p00 = xor_ln136_5_fu_878_p2;

assign mul_ln136_5_fu_887_p1 = zext_ln137_13_cast_reg_2247;

assign mul_ln136_fu_761_p0 = mul_ln136_fu_761_p00;

assign mul_ln136_fu_761_p00 = xor_ln136_fu_752_p2;

assign mul_ln136_fu_761_p1 = zext_ln137_13_cast_reg_2247;

assign off_val_1_fu_726_p3 = ((icmp_ln65_1_fu_703_p2[0:0] == 1'b1) ? 8'd0 : sub_ln70_1_fu_713_p2);

assign off_val_fu_686_p3 = ((icmp_ln65_fu_663_p2[0:0] == 1'b1) ? 8'd0 : sub_ln70_fu_673_p2);

assign on_val_1_fu_718_p3 = ((icmp_ln65_1_fu_703_p2[0:0] == 1'b1) ? sub_ln66_1_fu_708_p2 : 8'd0);

assign on_val_fu_678_p3 = ((icmp_ln65_fu_663_p2[0:0] == 1'b1) ? sub_ln66_fu_668_p2 : 8'd0);

assign or_ln92_10_fu_1935_p6 = {{{{{{{{1'd1}, {trunc_ln88_10_fu_1932_p1}}}, {config_default_weight_val}}}, {tmp_16_reg_2787}}}, {2'd2}};

assign or_ln92_11_fu_2039_p6 = {{{{{{{{1'd1}, {trunc_ln88_11_fu_2036_p1}}}, {config_default_weight_val}}}, {lshr_ln_reg_2297_pp0_iter1_reg}}}, {1'd1}};

assign or_ln92_12_fu_2013_p6 = {{{{{{{{1'd1}, {trunc_ln88_12_fu_2010_p1}}}, {config_default_weight_val}}}, {lshr_ln_reg_2297_pp0_iter1_reg}}}, {1'd1}};

assign or_ln92_13_fu_1909_p6 = {{{{{{{{1'd1}, {trunc_ln88_13_fu_1906_p1}}}, {config_default_weight_val}}}, {tmp_16_reg_2787}}}, {2'd2}};

assign or_ln92_14_fu_1987_p6 = {{{{{{{{1'd1}, {trunc_ln88_14_fu_1984_p1}}}, {config_default_weight_val}}}, {lshr_ln_reg_2297_pp0_iter1_reg}}}, {1'd1}};

assign or_ln92_15_fu_2117_p6 = {{{{{{{{1'd1}, {trunc_ln88_15_fu_2114_p1}}}, {config_default_weight_val}}}, {tmp_16_reg_2787}}}, {2'd3}};

assign or_ln92_16_fu_2091_p6 = {{{{{{{{1'd1}, {trunc_ln88_16_fu_2088_p1}}}, {config_default_weight_val}}}, {tmp_16_reg_2787}}}, {2'd3}};

assign or_ln92_17_fu_2065_p6 = {{{{{{{{1'd1}, {trunc_ln88_17_fu_2062_p1}}}, {config_default_weight_val}}}, {tmp_16_reg_2787}}}, {2'd3}};

assign or_ln92_1_fu_1667_p5 = {{{{{{1'd1}, {trunc_ln88_5_fu_1664_p1}}}, {config_default_weight_val}}}, {ch_2_reg_2277_pp0_iter1_reg}};

assign or_ln92_2_fu_1795_p6 = {{{{{{{{1'd1}, {trunc_ln88_6_fu_1792_p1}}}, {config_default_weight_val}}}, {trunc_ln203_reg_2735}}}, {1'd1}};

assign or_ln92_3_fu_1599_p6 = {{{{{{{{1'd1}, {trunc_ln88_fu_1596_p1}}}, {config_default_weight_val}}}, {trunc_ln203_fu_1539_p1}}}, {1'd0}};

assign or_ln92_4_fu_1764_p6 = {{{{{{{{1'd1}, {trunc_ln88_7_fu_1761_p1}}}, {config_default_weight_val}}}, {trunc_ln203_reg_2735}}}, {1'd1}};

assign or_ln92_5_fu_1685_p5 = {{{{{{1'd1}, {trunc_ln88_3_fu_1682_p1}}}, {config_default_weight_val}}}, {ch_2_reg_2277_pp0_iter1_reg}};

assign or_ln92_6_fu_1738_p6 = {{{{{{{{1'd1}, {trunc_ln88_8_fu_1735_p1}}}, {config_default_weight_val}}}, {trunc_ln203_reg_2735}}}, {1'd1}};

assign or_ln92_7_fu_1572_p6 = {{{{{{{{1'd1}, {trunc_ln88_1_fu_1569_p1}}}, {config_default_weight_val}}}, {trunc_ln203_fu_1539_p1}}}, {1'd0}};

assign or_ln92_8_fu_1545_p6 = {{{{{{{{1'd1}, {trunc_ln88_4_fu_1542_p1}}}, {config_default_weight_val}}}, {trunc_ln203_fu_1539_p1}}}, {1'd0}};

assign or_ln92_9_fu_1961_p6 = {{{{{{{{1'd1}, {trunc_ln88_9_fu_1958_p1}}}, {config_default_weight_val}}}, {tmp_16_reg_2787}}}, {2'd2}};

assign or_ln92_s_fu_1709_p5 = {{{{{{1'd1}, {trunc_ln88_2_fu_1706_p1}}}, {config_default_weight_val}}}, {ch_2_reg_2277_pp0_iter1_reg}};

assign or_ln_fu_645_p3 = {{lshr_ln_fu_621_p4}, {1'd1}};

assign p_ZL13encoder_frame_0_address0 = zext_ln192_2_fu_631_p1;

assign p_ZL13encoder_frame_0_ce0 = p_ZL13encoder_frame_0_ce0_local;

assign p_ZL13encoder_frame_1_address0 = zext_ln192_2_fu_631_p1;

assign p_ZL13encoder_frame_1_ce0 = p_ZL13encoder_frame_1_ce0_local;

assign p_ZL17encoder_phase_acc_0_address0 = p_ZL17encoder_phase_acc_0_address0_local;

assign p_ZL17encoder_phase_acc_0_address1 = p_ZL17encoder_phase_acc_0_address1_local;

assign p_ZL17encoder_phase_acc_0_ce0 = p_ZL17encoder_phase_acc_0_ce0_local;

assign p_ZL17encoder_phase_acc_0_ce1 = p_ZL17encoder_phase_acc_0_ce1_local;

assign p_ZL17encoder_phase_acc_0_d1 = p_ZL17encoder_phase_acc_0_d1_local;

assign p_ZL17encoder_phase_acc_0_we1 = p_ZL17encoder_phase_acc_0_we1_local;

assign p_ZL17encoder_phase_acc_1_address0 = p_ZL17encoder_phase_acc_1_address0_local;

assign p_ZL17encoder_phase_acc_1_address1 = p_ZL17encoder_phase_acc_1_address1_local;

assign p_ZL17encoder_phase_acc_1_ce0 = p_ZL17encoder_phase_acc_1_ce0_local;

assign p_ZL17encoder_phase_acc_1_ce1 = p_ZL17encoder_phase_acc_1_ce1_local;

assign p_ZL17encoder_phase_acc_1_d1 = p_ZL17encoder_phase_acc_1_d1_local;

assign p_ZL17encoder_phase_acc_1_we1 = p_ZL17encoder_phase_acc_1_we1_local;

assign p_ZL22encoder_temporal_fired_0_address0 = p_ZL22encoder_temporal_fired_0_address0_local;

assign p_ZL22encoder_temporal_fired_0_address1 = p_ZL22encoder_temporal_fired_0_address1_local;

assign p_ZL22encoder_temporal_fired_0_ce0 = p_ZL22encoder_temporal_fired_0_ce0_local;

assign p_ZL22encoder_temporal_fired_0_ce1 = p_ZL22encoder_temporal_fired_0_ce1_local;

assign p_ZL22encoder_temporal_fired_0_d1 = p_ZL22encoder_temporal_fired_0_d1_local;

assign p_ZL22encoder_temporal_fired_0_we1 = p_ZL22encoder_temporal_fired_0_we1_local;

assign p_ZL22encoder_temporal_fired_1_address0 = p_ZL22encoder_temporal_fired_1_address0_local;

assign p_ZL22encoder_temporal_fired_1_address1 = p_ZL22encoder_temporal_fired_1_address1_local;

assign p_ZL22encoder_temporal_fired_1_ce0 = p_ZL22encoder_temporal_fired_1_ce0_local;

assign p_ZL22encoder_temporal_fired_1_ce1 = p_ZL22encoder_temporal_fired_1_ce1_local;

assign p_ZL22encoder_temporal_fired_1_d1 = p_ZL22encoder_temporal_fired_1_d1_local;

assign p_ZL22encoder_temporal_fired_1_we1 = p_ZL22encoder_temporal_fired_1_we1_local;

assign p_ZL22encoder_temporal_start_0_address0 = p_ZL22encoder_temporal_start_0_address0_local;

assign p_ZL22encoder_temporal_start_0_address1 = p_ZL22encoder_temporal_start_0_address1_local;

assign p_ZL22encoder_temporal_start_0_ce0 = p_ZL22encoder_temporal_start_0_ce0_local;

assign p_ZL22encoder_temporal_start_0_ce1 = p_ZL22encoder_temporal_start_0_ce1_local;

assign p_ZL22encoder_temporal_start_0_d1 = p_ZL22encoder_temporal_start_0_d1_local;

assign p_ZL22encoder_temporal_start_0_we1 = p_ZL22encoder_temporal_start_0_we1_local;

assign p_ZL22encoder_temporal_start_1_address0 = p_ZL22encoder_temporal_start_1_address0_local;

assign p_ZL22encoder_temporal_start_1_address1 = p_ZL22encoder_temporal_start_1_address1_local;

assign p_ZL22encoder_temporal_start_1_ce0 = p_ZL22encoder_temporal_start_1_ce0_local;

assign p_ZL22encoder_temporal_start_1_ce1 = p_ZL22encoder_temporal_start_1_ce1_local;

assign p_ZL22encoder_temporal_start_1_d1 = p_ZL22encoder_temporal_start_1_d1_local;

assign p_ZL22encoder_temporal_start_1_we1 = p_ZL22encoder_temporal_start_1_we1_local;

assign random_1_fu_1026_p3 = {{xor_ln42_1_fu_1020_p2}, {grp_fu_543_p4}};

assign random_2_fu_1172_p4 = {{{xor_ln42_2_fu_1166_p2}, {xor_ln42_fu_1111_p2}}, {grp_fu_561_p4}};

assign random_3_fu_1414_p3 = {{xor_ln42_3_fu_1408_p2}, {grp_fu_543_p4}};

assign random_4_fu_1869_p3 = {{xor_ln42_4_fu_1863_p2}, {grp_fu_543_p4}};

assign random_5_fu_1469_p4 = {{{xor_ln42_5_fu_1463_p2}, {xor_ln42_3_fu_1408_p2}}, {grp_fu_561_p4}};

assign random_fu_1117_p3 = {{xor_ln42_fu_1111_p2}, {grp_fu_543_p4}};

assign select_ln158_1_fu_1526_p3 = ((icmp_ln158_1_fu_1518_p2[0:0] == 1'b1) ? sub_ln159_1_fu_1522_p2 : add_ln155_1_reg_2650);

assign select_ln158_2_fu_1631_p3 = ((icmp_ln158_2_fu_1623_p2[0:0] == 1'b1) ? sub_ln159_2_fu_1627_p2 : add_ln155_2_reg_2667);

assign select_ln158_3_fu_1251_p3 = ((icmp_ln158_3_fu_1243_p2[0:0] == 1'b1) ? sub_ln159_3_fu_1247_p2 : add_ln155_3_reg_2549);

assign select_ln158_4_fu_1656_p3 = ((icmp_ln158_4_fu_1648_p2[0:0] == 1'b1) ? sub_ln159_4_fu_1652_p2 : add_ln155_4_reg_2679);

assign select_ln158_5_fu_1267_p3 = ((icmp_ln158_5_fu_1259_p2[0:0] == 1'b1) ? sub_ln159_5_fu_1263_p2 : add_ln155_5_reg_2556);

assign select_ln158_fu_1325_p3 = ((icmp_ln158_fu_1315_p2[0:0] == 1'b1) ? sub_ln159_fu_1320_p2 : add_ln155_fu_1310_p2);

assign sext_ln92_10_fu_1947_p1 = $signed(or_ln92_10_fu_1935_p6);

assign sext_ln92_11_fu_2051_p1 = $signed(or_ln92_11_fu_2039_p6);

assign sext_ln92_12_fu_2025_p1 = $signed(or_ln92_12_fu_2013_p6);

assign sext_ln92_13_fu_1921_p1 = $signed(or_ln92_13_fu_1909_p6);

assign sext_ln92_14_fu_1999_p1 = $signed(or_ln92_14_fu_1987_p6);

assign sext_ln92_15_fu_2129_p1 = $signed(or_ln92_15_fu_2117_p6);

assign sext_ln92_16_fu_2103_p1 = $signed(or_ln92_16_fu_2091_p6);

assign sext_ln92_17_fu_2077_p1 = $signed(or_ln92_17_fu_2065_p6);

assign sext_ln92_1_fu_1585_p1 = $signed(or_ln92_7_fu_1572_p6);

assign sext_ln92_2_fu_1719_p1 = $signed(or_ln92_s_fu_1709_p5);

assign sext_ln92_3_fu_1695_p1 = $signed(or_ln92_5_fu_1685_p5);

assign sext_ln92_4_fu_1558_p1 = $signed(or_ln92_8_fu_1545_p6);

assign sext_ln92_5_fu_1677_p1 = $signed(or_ln92_1_fu_1667_p5);

assign sext_ln92_6_fu_1807_p1 = $signed(or_ln92_2_fu_1795_p6);

assign sext_ln92_7_fu_1776_p1 = $signed(or_ln92_4_fu_1764_p6);

assign sext_ln92_8_fu_1750_p1 = $signed(or_ln92_6_fu_1738_p6);

assign sext_ln92_9_fu_1973_p1 = $signed(or_ln92_9_fu_1961_p6);

assign sext_ln92_fu_1612_p1 = $signed(or_ln92_3_fu_1599_p6);

assign sub_ln159_1_fu_1522_p2 = (add_ln155_1_reg_2650 - config_delta_decay_val);

assign sub_ln159_2_fu_1627_p2 = (add_ln155_2_reg_2667 - config_delta_decay_val);

assign sub_ln159_3_fu_1247_p2 = (add_ln155_3_reg_2549 - config_delta_decay_val);

assign sub_ln159_4_fu_1652_p2 = (add_ln155_4_reg_2679 - config_delta_decay_val);

assign sub_ln159_5_fu_1263_p2 = (add_ln155_5_reg_2556 - config_delta_decay_val);

assign sub_ln159_fu_1320_p2 = (add_ln155_fu_1310_p2 - config_delta_decay_val);

assign sub_ln165_1_fu_1730_p2 = (select_ln158_1_reg_2722 - config_delta_threshold_val);

assign sub_ln165_2_fu_1818_p2 = (select_ln158_2_reg_2751 - config_delta_threshold_val);

assign sub_ln165_3_fu_1494_p2 = (select_ln158_3_reg_2633 - config_delta_threshold_val);

assign sub_ln165_4_fu_1892_p2 = (select_ln158_4_reg_2764 - config_delta_threshold_val);

assign sub_ln165_5_fu_1503_p2 = (select_ln158_5_reg_2639 - config_delta_threshold_val);

assign sub_ln165_fu_1787_p2 = (select_ln158_reg_2657 - config_delta_threshold_val);

assign sub_ln66_1_fu_708_p2 = (p_ZL13encoder_frame_1_q0 - config_baseline_val);

assign sub_ln66_fu_668_p2 = (p_ZL13encoder_frame_0_q0 - config_baseline_val);

assign sub_ln70_1_fu_713_p2 = (config_baseline_val - p_ZL13encoder_frame_1_q0);

assign sub_ln70_fu_673_p2 = (config_baseline_val - p_ZL13encoder_frame_0_q0);

assign time_read_reg_2223 = time_r;

assign tmp_25_fu_1083_p3 = lfsr[32'd5];

assign tmp_26_fu_1091_p3 = lfsr[32'd2];

assign tmp_27_fu_984_p3 = lfsr[32'd3];

assign tmp_28_fu_992_p3 = lfsr[32'd5];

assign tmp_30_fu_1000_p3 = lfsr[32'd2];

assign tmp_31_fu_1130_p3 = lfsr[32'd4];

assign tmp_37_fu_1138_p3 = lfsr[32'd6];

assign tmp_38_fu_1146_p3 = lfsr[32'd1];

assign tmp_40_fu_1380_p3 = lfsr[32'd5];

assign tmp_46_fu_1388_p3 = lfsr[32'd2];

assign tmp_47_fu_1827_p3 = lfsr[32'd3];

assign tmp_48_fu_1835_p3 = lfsr[32'd5];

assign tmp_49_fu_1843_p3 = lfsr[32'd2];

assign tmp_51_fu_1427_p3 = lfsr[32'd4];

assign tmp_52_fu_1435_p3 = lfsr[32'd6];

assign tmp_53_fu_1443_p3 = lfsr[32'd1];

assign trunc_ln203_fu_1539_p1 = ch_2_reg_2277_pp0_iter1_reg[8:0];

assign trunc_ln41_1_fu_980_p1 = lfsr[0:0];

assign trunc_ln41_2_fu_1376_p1 = lfsr[0:0];

assign trunc_ln41_3_fu_1823_p1 = lfsr[0:0];

assign trunc_ln41_fu_1079_p1 = lfsr[0:0];

assign trunc_ln88_10_fu_1932_p1 = time_r[13:0];

assign trunc_ln88_11_fu_2036_p1 = time_r[13:0];

assign trunc_ln88_12_fu_2010_p1 = time_r[13:0];

assign trunc_ln88_13_fu_1906_p1 = time_r[13:0];

assign trunc_ln88_14_fu_1984_p1 = time_r[13:0];

assign trunc_ln88_15_fu_2114_p1 = time_r[13:0];

assign trunc_ln88_16_fu_2088_p1 = time_r[13:0];

assign trunc_ln88_17_fu_2062_p1 = time_r[13:0];

assign trunc_ln88_1_fu_1569_p1 = time_r[13:0];

assign trunc_ln88_2_fu_1706_p1 = time_r[13:0];

assign trunc_ln88_3_fu_1682_p1 = time_r[13:0];

assign trunc_ln88_4_fu_1542_p1 = time_r[13:0];

assign trunc_ln88_5_fu_1664_p1 = time_r[13:0];

assign trunc_ln88_6_fu_1792_p1 = time_r[13:0];

assign trunc_ln88_7_fu_1761_p1 = time_r[13:0];

assign trunc_ln88_8_fu_1735_p1 = time_r[13:0];

assign trunc_ln88_9_fu_1958_p1 = time_r[13:0];

assign trunc_ln88_fu_1596_p1 = time_r[13:0];

assign xor_ln136_1_fu_956_p2 = (input_reg_2361 ^ 8'd255);

assign xor_ln136_2_fu_776_p2 = (off_val_reg_2375 ^ 8'd255);

assign xor_ln136_3_fu_854_p2 = (on_val_1_reg_2423 ^ 8'd255);

assign xor_ln136_4_fu_1193_p2 = (value_8_reg_2416 ^ 8'd255);

assign xor_ln136_5_fu_878_p2 = (off_val_1_reg_2430 ^ 8'd255);

assign xor_ln136_fu_752_p2 = (on_val_reg_2368 ^ 8'd255);

assign xor_ln42_10_fu_1154_p2 = (tmp_37_fu_1138_p3 ^ tmp_31_fu_1130_p3);

assign xor_ln42_11_fu_1160_p2 = (tmp_38_fu_1146_p3 ^ grp_fu_553_p3);

assign xor_ln42_12_fu_1396_p2 = (trunc_ln41_2_fu_1376_p1 ^ grp_fu_553_p3);

assign xor_ln42_13_fu_1402_p2 = (tmp_46_fu_1388_p3 ^ tmp_40_fu_1380_p3);

assign xor_ln42_14_fu_1851_p2 = (trunc_ln41_3_fu_1823_p1 ^ tmp_47_fu_1827_p3);

assign xor_ln42_15_fu_1857_p2 = (tmp_49_fu_1843_p3 ^ tmp_48_fu_1835_p3);

assign xor_ln42_16_fu_1451_p2 = (tmp_52_fu_1435_p3 ^ tmp_51_fu_1427_p3);

assign xor_ln42_17_fu_1457_p2 = (tmp_53_fu_1443_p3 ^ grp_fu_553_p3);

assign xor_ln42_1_fu_1020_p2 = (xor_ln42_9_fu_1014_p2 ^ xor_ln42_8_fu_1008_p2);

assign xor_ln42_2_fu_1166_p2 = (xor_ln42_11_fu_1160_p2 ^ xor_ln42_10_fu_1154_p2);

assign xor_ln42_3_fu_1408_p2 = (xor_ln42_13_fu_1402_p2 ^ xor_ln42_12_fu_1396_p2);

assign xor_ln42_4_fu_1863_p2 = (xor_ln42_15_fu_1857_p2 ^ xor_ln42_14_fu_1851_p2);

assign xor_ln42_5_fu_1463_p2 = (xor_ln42_17_fu_1457_p2 ^ xor_ln42_16_fu_1451_p2);

assign xor_ln42_6_fu_1105_p2 = (trunc_ln41_fu_1079_p1 ^ grp_fu_553_p3);

assign xor_ln42_7_fu_1099_p2 = (tmp_26_fu_1091_p3 ^ tmp_25_fu_1083_p3);

assign xor_ln42_8_fu_1008_p2 = (trunc_ln41_1_fu_980_p1 ^ tmp_27_fu_984_p3);

assign xor_ln42_9_fu_1014_p2 = (tmp_30_fu_1000_p3 ^ tmp_28_fu_992_p3);

assign xor_ln42_fu_1111_p2 = (xor_ln42_7_fu_1099_p2 ^ xor_ln42_6_fu_1105_p2);

assign zext_ln108_cast_fu_585_p1 = zext_ln108;

assign zext_ln137_10_fu_1350_p1 = spike_delay_4_reg_2607;

assign zext_ln137_11_fu_1230_p1 = p_ZL22encoder_temporal_start_1_q0;

assign zext_ln137_12_fu_1234_p1 = spike_delay_5_reg_2529;

assign zext_ln137_13_cast_fu_581_p1 = zext_ln137_13;

assign zext_ln137_1_fu_1045_p1 = p_ZL22encoder_temporal_start_0_load_reg_2476;

assign zext_ln137_2_fu_1048_p1 = spike_delay_reg_2471;

assign zext_ln137_3_fu_1285_p1 = p_ZL22encoder_temporal_start_0_q0;

assign zext_ln137_4_fu_1289_p1 = spike_delay_1_reg_2567;

assign zext_ln137_5_fu_1062_p1 = p_ZL22encoder_temporal_start_1_load_reg_2486;

assign zext_ln137_6_fu_1065_p1 = spike_delay_2_reg_2481;

assign zext_ln137_7_fu_1217_p1 = p_ZL22encoder_temporal_start_0_q0;

assign zext_ln137_8_fu_1221_p1 = spike_delay_3_reg_2515;

assign zext_ln137_9_fu_1346_p1 = p_ZL22encoder_temporal_start_1_q0;

assign zext_ln137_fu_589_p1 = time_r;

assign zext_ln154_1_fu_1298_p1 = input_reg_2361;

assign zext_ln154_2_fu_1338_p1 = off_val_reg_2375;

assign zext_ln154_3_fu_938_p1 = on_val_1_reg_2423;

assign zext_ln154_4_fu_1359_p1 = value_8_reg_2416;

assign zext_ln154_5_fu_947_p1 = off_val_1_reg_2430;

assign zext_ln154_fu_1307_p1 = on_val_reg_2368;

assign zext_ln192_1_fu_617_p1 = ap_sig_allocacmp_ch_2;

assign zext_ln192_2_fu_631_p1 = lshr_ln_fu_621_p4;

assign zext_ln192_3_fu_694_p1 = or_ln_reg_2347;

assign zext_ln192_4_fu_653_p1 = or_ln_fu_645_p3;

assign zext_ln192_fu_607_p1 = ap_sig_allocacmp_ch_2;

always @ (posedge ap_clk) begin
    zext_ln137_13_cast_reg_2247[23:16] <= 8'b00000000;
    zext_ln108_cast_reg_2257[23:16] <= 8'b00000000;
    zext_ln137_reg_2267[32] <= 1'b0;
    zext_ln192_reg_2291[63:10] <= 54'b000000000000000000000000000000000000000000000000000000;
    zext_ln192_2_reg_2304[63:9] <= 55'b0000000000000000000000000000000000000000000000000000000;
    or_ln_reg_2347[0] <= 1'b1;
    zext_ln192_3_reg_2410[0] <= 1'b1;
    zext_ln192_3_reg_2410[63:10] <= 54'b000000000000000000000000000000000000000000000000000000;
    p_ZL22encoder_temporal_fired_0_addr_2_reg_2437[0] <= 1'b1;
    p_ZL22encoder_temporal_fired_1_addr_2_reg_2443[0] <= 1'b1;
    p_ZL17encoder_phase_acc_0_addr_2_reg_2449[0] <= 1'b1;
    p_ZL17encoder_phase_acc_1_addr_2_reg_2455[0] <= 1'b1;
end

endmodule 
