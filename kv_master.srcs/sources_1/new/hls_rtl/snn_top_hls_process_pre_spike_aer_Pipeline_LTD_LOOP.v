





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_process_pre_spike_aer_Pipeline_LTD_LOOP (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        current_time,
        pre_id,
        post_traces_trace_1_address0,
        post_traces_trace_1_ce0,
        post_traces_trace_1_q0,
        post_traces_last_spike_time_1_address0,
        post_traces_last_spike_time_1_ce0,
        post_traces_last_spike_time_1_q0,
        post_traces_trace_0_address0,
        post_traces_trace_0_ce0,
        post_traces_trace_0_q0,
        post_traces_last_spike_time_0_address0,
        post_traces_last_spike_time_0_ce0,
        post_traces_last_spike_time_0_q0,
        p_ZL13weight_memory_0_address0,
        p_ZL13weight_memory_0_ce0,
        p_ZL13weight_memory_0_q0,
        p_ZL13weight_memory_0_address1,
        p_ZL13weight_memory_0_ce1,
        p_ZL13weight_memory_0_we1,
        p_ZL13weight_memory_0_d1,
        p_ZL13weight_memory_1_address0,
        p_ZL13weight_memory_1_ce0,
        p_ZL13weight_memory_1_q0,
        p_ZL13weight_memory_1_address1,
        p_ZL13weight_memory_1_ce1,
        p_ZL13weight_memory_1_we1,
        p_ZL13weight_memory_1_d1
);

parameter    ap_ST_fsm_pp0_stage0 = 2'd1;
parameter    ap_ST_fsm_pp0_stage1 = 2'd2;

input   ap_clk;
input   ap_rst;
input   ap_start;
output   ap_done;
output   ap_idle;
output   ap_ready;
input  [15:0] current_time;
input  [7:0] pre_id;
output  [6:0] post_traces_trace_1_address0;
output   post_traces_trace_1_ce0;
input  [7:0] post_traces_trace_1_q0;
output  [6:0] post_traces_last_spike_time_1_address0;
output   post_traces_last_spike_time_1_ce0;
input  [15:0] post_traces_last_spike_time_1_q0;
output  [6:0] post_traces_trace_0_address0;
output   post_traces_trace_0_ce0;
input  [7:0] post_traces_trace_0_q0;
output  [6:0] post_traces_last_spike_time_0_address0;
output   post_traces_last_spike_time_0_ce0;
input  [15:0] post_traces_last_spike_time_0_q0;
output  [14:0] p_ZL13weight_memory_0_address0;
output   p_ZL13weight_memory_0_ce0;
input  [7:0] p_ZL13weight_memory_0_q0;
output  [14:0] p_ZL13weight_memory_0_address1;
output   p_ZL13weight_memory_0_ce1;
output   p_ZL13weight_memory_0_we1;
output  [7:0] p_ZL13weight_memory_0_d1;
output  [14:0] p_ZL13weight_memory_1_address0;
output   p_ZL13weight_memory_1_ce0;
input  [7:0] p_ZL13weight_memory_1_q0;
output  [14:0] p_ZL13weight_memory_1_address1;
output   p_ZL13weight_memory_1_ce1;
output   p_ZL13weight_memory_1_we1;
output  [7:0] p_ZL13weight_memory_1_d1;

reg ap_idle;

(* fsm_encoding = "none" *) reg   [1:0] ap_CS_fsm;
wire    ap_CS_fsm_pp0_stage0;
reg    ap_enable_reg_pp0_iter0;
reg    ap_enable_reg_pp0_iter1;
reg    ap_enable_reg_pp0_iter2;
reg    ap_enable_reg_pp0_iter3;
reg    ap_enable_reg_pp0_iter4;
reg    ap_idle_pp0;
wire    ap_CS_fsm_pp0_stage1;
wire    ap_block_pp0_stage1_subdone;
reg    ap_enable_reg_pp0_iter0_reg;
reg   [0:0] tmp_reg_582;
reg    ap_condition_exit_pp0_iter0_stage1;
wire    ap_loop_exit_ready;
reg    ap_ready_int;
wire   [7:0] EXP_DECAY_LUT_q0;
wire    ap_block_pp0_stage0_11001;
wire   [0:0] tmp_fu_222_p3;
reg   [0:0] tmp_reg_582_pp0_iter1_reg;
reg   [0:0] tmp_reg_582_pp0_iter2_reg;
wire   [6:0] lshr_ln9_fu_230_p4;
reg   [6:0] lshr_ln9_reg_586;
reg   [6:0] lshr_ln9_reg_586_pp0_iter1_reg;
wire   [63:0] zext_ln367_fu_240_p1;
reg   [63:0] zext_ln367_reg_591;
reg   [7:0] post_t_trace_1_reg_611;
wire    ap_block_pp0_stage1_11001;
wire   [15:0] dt_fu_258_p2;
reg   [15:0] dt_reg_617;
wire   [0:0] icmp_ln321_fu_273_p2;
reg   [0:0] icmp_ln321_reg_622;
reg   [0:0] icmp_ln321_reg_622_pp0_iter1_reg;
wire   [15:0] dt_1_fu_279_p2;
reg   [15:0] dt_1_reg_627;
wire   [0:0] icmp_ln321_1_fu_294_p2;
reg   [0:0] icmp_ln321_1_reg_632;
reg   [0:0] icmp_ln321_1_reg_632_pp0_iter1_reg;
wire   [0:0] icmp_ln315_fu_304_p2;
reg   [0:0] icmp_ln315_reg_647;
wire   [15:0] mul_ln325_fu_316_p2;
reg   [15:0] mul_ln325_reg_652;
reg   [7:0] post_t_trace_reg_657;
reg   [14:0] p_ZL13weight_memory_0_addr_reg_668;
reg   [14:0] p_ZL13weight_memory_0_addr_reg_668_pp0_iter3_reg;
reg   [14:0] p_ZL13weight_memory_1_addr_reg_674;
reg   [14:0] p_ZL13weight_memory_1_addr_reg_674_pp0_iter3_reg;
wire   [7:0] post_trace_val_1_fu_351_p3;
reg   [7:0] post_trace_val_1_reg_680;
wire   [0:0] icmp_ln376_fu_359_p2;
reg   [0:0] icmp_ln376_reg_685;
reg   [0:0] icmp_ln376_reg_685_pp0_iter3_reg;
wire   [0:0] icmp_ln315_1_fu_365_p2;
reg   [0:0] icmp_ln315_1_reg_689;
wire   [15:0] mul_ln325_1_fu_377_p2;
reg   [15:0] mul_ln325_1_reg_694;
reg  signed [7:0] current_w_reg_699;
reg   [0:0] bit_sel_reg_704;
wire   [6:0] trunc_ln383_fu_391_p1;
reg   [6:0] trunc_ln383_reg_709;
wire   [7:0] post_trace_val_3_fu_408_p3;
reg   [7:0] post_trace_val_3_reg_714;
wire   [0:0] icmp_ln376_1_fu_416_p2;
reg   [0:0] icmp_ln376_1_reg_719;
reg   [0:0] icmp_ln376_1_reg_719_pp0_iter3_reg;
wire   [9:0] w_fu_464_p2;
reg   [9:0] w_reg_723;
wire   [7:0] trunc_ln337_fu_470_p1;
reg   [7:0] trunc_ln337_reg_728;
reg  signed [7:0] current_w_1_reg_733;
reg   [0:0] bit_sel1_reg_738;
wire   [6:0] trunc_ln383_1_fu_482_p1;
reg   [6:0] trunc_ln383_1_reg_743;
wire   [9:0] w_1_fu_541_p2;
reg   [9:0] w_1_reg_748;
wire   [7:0] trunc_ln337_1_fu_547_p1;
reg   [7:0] trunc_ln337_1_reg_753;
wire    ap_block_pp0_stage0_subdone;
wire    ap_block_pp0_stage0;
wire   [63:0] zext_ln325_1_fu_300_p1;
wire   [63:0] zext_ln325_4_fu_322_p1;
wire    ap_block_pp0_stage1;
wire   [63:0] zext_ln379_fu_332_p1;
reg   [8:0] j_fu_92;
wire   [8:0] add_ln367_fu_247_p2;
wire    ap_loop_init;
reg   [8:0] ap_sig_allocacmp_j_1;
reg    post_traces_trace_0_ce0_local;
reg    post_traces_last_spike_time_0_ce0_local;
reg    post_traces_last_spike_time_1_ce0_local;
reg    EXP_DECAY_LUT_ce0_local;
reg   [3:0] EXP_DECAY_LUT_address0_local;
reg    post_traces_trace_1_ce0_local;
reg    p_ZL13weight_memory_0_ce0_local;
reg    p_ZL13weight_memory_0_we1_local;
wire   [7:0] select_ln335_fu_491_p3;
reg    p_ZL13weight_memory_0_ce1_local;
reg    p_ZL13weight_memory_1_ce0_local;
reg    p_ZL13weight_memory_1_we1_local;
wire   [7:0] select_ln335_1_fu_556_p3;
reg    p_ZL13weight_memory_1_ce1_local;
wire   [11:0] tmp_54_fu_263_p4;
wire   [11:0] tmp_55_fu_284_p4;
wire   [7:0] mul_ln325_fu_316_p0;
wire   [7:0] mul_ln325_fu_316_p1;
wire   [14:0] tmp_s_fu_326_p3;
wire   [0:0] or_ln321_fu_347_p2;
wire   [7:0] post_trace_val_fu_338_p4;
wire   [7:0] mul_ln325_1_fu_377_p0;
wire   [7:0] mul_ln325_1_fu_377_p1;
wire  signed [7:0] bit_sel_fu_383_p1;
wire  signed [7:0] trunc_ln383_fu_391_p0;
wire   [0:0] or_ln321_1_fu_404_p2;
wire   [7:0] post_trace_val_2_fu_395_p4;
wire   [0:0] xor_ln383_fu_425_p2;
wire   [7:0] distance_fu_430_p3;
wire   [7:0] mul_ln384_fu_444_p0;
wire   [7:0] mul_ln384_fu_444_p1;
wire   [15:0] mul_ln384_fu_444_p2;
wire   [7:0] tmp_34_fu_450_p4;
wire  signed [9:0] sext_ln383_fu_422_p1;
wire   [9:0] zext_ln387_fu_460_p1;
wire  signed [7:0] bit_sel1_fu_474_p1;
wire  signed [7:0] trunc_ln383_1_fu_482_p0;
wire   [0:0] icmp_ln336_fu_486_p2;
wire   [0:0] xor_ln383_1_fu_502_p2;
wire   [7:0] distance_1_fu_507_p3;
wire   [7:0] mul_ln384_1_fu_521_p0;
wire   [7:0] mul_ln384_1_fu_521_p1;
wire   [15:0] mul_ln384_1_fu_521_p2;
wire   [7:0] tmp_35_fu_527_p4;
wire  signed [9:0] sext_ln383_1_fu_499_p1;
wire   [9:0] zext_ln387_1_fu_537_p1;
wire   [0:0] icmp_ln336_1_fu_551_p2;
reg    ap_done_reg;
wire    ap_continue_int;
reg    ap_done_int;
reg    ap_loop_exit_ready_pp0_iter1_reg;
reg    ap_condition_exit_pp0_iter3_stage0;
reg    ap_idle_pp0_0to2;
reg    ap_loop_exit_ready_pp0_iter2_reg;
reg    ap_loop_exit_ready_pp0_iter3_reg;
reg   [1:0] ap_NS_fsm;
wire    ap_enable_pp0;
wire    ap_start_int;
wire    ap_ready_sig;
wire    ap_done_sig;
wire   [15:0] mul_ln325_1_fu_377_p00;
wire   [15:0] mul_ln325_1_fu_377_p10;
wire   [15:0] mul_ln325_fu_316_p00;
wire   [15:0] mul_ln325_fu_316_p10;
wire   [15:0] mul_ln384_1_fu_521_p00;
wire   [15:0] mul_ln384_1_fu_521_p10;
wire   [15:0] mul_ln384_fu_444_p00;
wire   [15:0] mul_ln384_fu_444_p10;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 2'd1;
#0 ap_enable_reg_pp0_iter1 = 1'b0;
#0 ap_enable_reg_pp0_iter2 = 1'b0;
#0 ap_enable_reg_pp0_iter3 = 1'b0;
#0 ap_enable_reg_pp0_iter4 = 1'b0;
#0 ap_enable_reg_pp0_iter0_reg = 1'b0;
#0 j_fu_92 = 9'd0;
#0 ap_done_reg = 1'b0;
end

snn_top_hls_process_pre_spike_aer_Pipeline_LTD_LOOP_EXP_DECAY_LUT_ROM_AUTO_1R #(
    .DataWidth( 8 ),
    .AddressRange( 16 ),
    .AddressWidth( 4 ))
EXP_DECAY_LUT_U(
    .clk(ap_clk),
    .reset(ap_rst),
    .address0(EXP_DECAY_LUT_address0_local),
    .ce0(EXP_DECAY_LUT_ce0_local),
    .q0(EXP_DECAY_LUT_q0)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U88(
    .din0(mul_ln325_fu_316_p0),
    .din1(mul_ln325_fu_316_p1),
    .dout(mul_ln325_fu_316_p2)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U89(
    .din0(mul_ln325_1_fu_377_p0),
    .din1(mul_ln325_1_fu_377_p1),
    .dout(mul_ln325_1_fu_377_p2)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U90(
    .din0(mul_ln384_fu_444_p0),
    .din1(mul_ln384_fu_444_p1),
    .dout(mul_ln384_fu_444_p2)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U91(
    .din0(mul_ln384_1_fu_521_p0),
    .din1(mul_ln384_1_fu_521_p1),
    .dout(mul_ln384_1_fu_521_p2)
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
    .ap_loop_exit_ready(ap_condition_exit_pp0_iter0_stage1),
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
        ap_done_reg <= 1'b0;
    end else begin
        if ((ap_continue_int == 1'b1)) begin
            ap_done_reg <= 1'b0;
        end else if (((ap_loop_exit_ready_pp0_iter3_reg == 1'b1) & (1'b0 == ap_block_pp0_stage0_subdone) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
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
        if ((1'b1 == ap_condition_exit_pp0_iter0_stage1)) begin
            ap_enable_reg_pp0_iter1 <= 1'b0;
        end else if (((1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            ap_enable_reg_pp0_iter1 <= ap_enable_reg_pp0_iter0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter2 <= 1'b0;
    end else begin
        if (((1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            ap_enable_reg_pp0_iter2 <= ap_enable_reg_pp0_iter1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter3 <= 1'b0;
    end else begin
        if (((1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            ap_enable_reg_pp0_iter3 <= ap_enable_reg_pp0_iter2;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter4 <= 1'b0;
    end else begin
        if (((1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
            ap_enable_reg_pp0_iter4 <= 1'b0;
        end else if (((1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            ap_enable_reg_pp0_iter4 <= ap_enable_reg_pp0_iter3;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((ap_idle_pp0_0to2 == 1'b1) & (1'b1 == ap_condition_exit_pp0_iter3_stage0))) begin
        ap_loop_exit_ready_pp0_iter1_reg <= 1'b0;
    end else if (((1'b0 == ap_block_pp0_stage1_11001) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        ap_loop_exit_ready_pp0_iter1_reg <= ap_loop_exit_ready;
    end
end

always @ (posedge ap_clk) begin
    if (((ap_idle_pp0_0to2 == 1'b1) & (1'b1 == ap_condition_exit_pp0_iter3_stage0))) begin
        ap_loop_exit_ready_pp0_iter2_reg <= 1'b0;
    end else if (((1'b0 == ap_block_pp0_stage1_11001) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        ap_loop_exit_ready_pp0_iter2_reg <= ap_loop_exit_ready_pp0_iter1_reg;
    end
end

always @ (posedge ap_clk) begin
    if (((ap_idle_pp0_0to2 == 1'b1) & (1'b1 == ap_condition_exit_pp0_iter3_stage0))) begin
        ap_loop_exit_ready_pp0_iter3_reg <= 1'b0;
    end else if (((1'b0 == ap_block_pp0_stage1_11001) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        ap_loop_exit_ready_pp0_iter3_reg <= ap_loop_exit_ready_pp0_iter2_reg;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        if (((ap_enable_reg_pp0_iter0 == 1'b1) & (tmp_fu_222_p3 == 1'd0))) begin
            j_fu_92 <= add_ln367_fu_247_p2;
        end else if ((ap_loop_init == 1'b1)) begin
            j_fu_92 <= 9'd0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        bit_sel1_reg_738 <= bit_sel1_fu_474_p1[8'd7];
        icmp_ln315_1_reg_689 <= icmp_ln315_1_fu_365_p2;
        icmp_ln376_reg_685 <= icmp_ln376_fu_359_p2;
        icmp_ln376_reg_685_pp0_iter3_reg <= icmp_ln376_reg_685;
        lshr_ln9_reg_586 <= {{ap_sig_allocacmp_j_1[7:1]}};
        lshr_ln9_reg_586_pp0_iter1_reg <= lshr_ln9_reg_586;
        mul_ln325_1_reg_694 <= mul_ln325_1_fu_377_p2;
        p_ZL13weight_memory_0_addr_reg_668 <= zext_ln379_fu_332_p1;
        p_ZL13weight_memory_0_addr_reg_668_pp0_iter3_reg <= p_ZL13weight_memory_0_addr_reg_668;
        p_ZL13weight_memory_1_addr_reg_674 <= zext_ln379_fu_332_p1;
        p_ZL13weight_memory_1_addr_reg_674_pp0_iter3_reg <= p_ZL13weight_memory_1_addr_reg_674;
        post_trace_val_1_reg_680 <= post_trace_val_1_fu_351_p3;
        tmp_reg_582 <= ap_sig_allocacmp_j_1[32'd8];
        tmp_reg_582_pp0_iter1_reg <= tmp_reg_582;
        tmp_reg_582_pp0_iter2_reg <= tmp_reg_582_pp0_iter1_reg;
        trunc_ln337_reg_728 <= trunc_ln337_fu_470_p1;
        trunc_ln383_1_reg_743 <= trunc_ln383_1_fu_482_p1;
        w_reg_723 <= w_fu_464_p2;
        zext_ln367_reg_591[6 : 0] <= zext_ln367_fu_240_p1[6 : 0];
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage1_11001) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        bit_sel_reg_704 <= bit_sel_fu_383_p1[8'd7];
        dt_1_reg_627 <= dt_1_fu_279_p2;
        dt_reg_617 <= dt_fu_258_p2;
        icmp_ln315_reg_647 <= icmp_ln315_fu_304_p2;
        icmp_ln321_1_reg_632 <= icmp_ln321_1_fu_294_p2;
        icmp_ln321_1_reg_632_pp0_iter1_reg <= icmp_ln321_1_reg_632;
        icmp_ln321_reg_622 <= icmp_ln321_fu_273_p2;
        icmp_ln321_reg_622_pp0_iter1_reg <= icmp_ln321_reg_622;
        icmp_ln376_1_reg_719 <= icmp_ln376_1_fu_416_p2;
        icmp_ln376_1_reg_719_pp0_iter3_reg <= icmp_ln376_1_reg_719;
        mul_ln325_reg_652 <= mul_ln325_fu_316_p2;
        post_t_trace_1_reg_611 <= post_traces_trace_0_q0;
        post_t_trace_reg_657 <= post_traces_trace_1_q0;
        post_trace_val_3_reg_714 <= post_trace_val_3_fu_408_p3;
        trunc_ln337_1_reg_753 <= trunc_ln337_1_fu_547_p1;
        trunc_ln383_reg_709 <= trunc_ln383_fu_391_p1;
        w_1_reg_748 <= w_1_fu_541_p2;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        current_w_1_reg_733 <= p_ZL13weight_memory_1_q0;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        current_w_reg_699 <= p_ZL13weight_memory_0_q0;
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter1 == 1'b1)) begin
        if (((1'b0 == ap_block_pp0_stage1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            EXP_DECAY_LUT_address0_local = zext_ln325_4_fu_322_p1;
        end else if (((1'b0 == ap_block_pp0_stage0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
            EXP_DECAY_LUT_address0_local = zext_ln325_1_fu_300_p1;
        end else begin
            EXP_DECAY_LUT_address0_local = 'bx;
        end
    end else begin
        EXP_DECAY_LUT_address0_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0)))) begin
        EXP_DECAY_LUT_ce0_local = 1'b1;
    end else begin
        EXP_DECAY_LUT_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((tmp_reg_582 == 1'd1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        ap_condition_exit_pp0_iter0_stage1 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter0_stage1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (tmp_reg_582_pp0_iter2_reg == 1'd1))) begin
        ap_condition_exit_pp0_iter3_stage0 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter3_stage0 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_loop_exit_ready_pp0_iter3_reg == 1'b1) & (1'b0 == ap_block_pp0_stage0_subdone) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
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
    if (((ap_start_int == 1'b0) & (ap_idle_pp0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_idle = 1'b1;
    end else begin
        ap_idle = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter4 == 1'b0) & (ap_enable_reg_pp0_iter3 == 1'b0) & (ap_enable_reg_pp0_iter2 == 1'b0) & (ap_enable_reg_pp0_iter1 == 1'b0) & (ap_enable_reg_pp0_iter0 == 1'b0))) begin
        ap_idle_pp0 = 1'b1;
    end else begin
        ap_idle_pp0 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter2 == 1'b0) & (ap_enable_reg_pp0_iter1 == 1'b0) & (ap_enable_reg_pp0_iter0 == 1'b0))) begin
        ap_idle_pp0_0to2 = 1'b1;
    end else begin
        ap_idle_pp0_0to2 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        ap_ready_int = 1'b1;
    end else begin
        ap_ready_int = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0) & (ap_loop_init == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_sig_allocacmp_j_1 = 9'd0;
    end else begin
        ap_sig_allocacmp_j_1 = j_fu_92;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_0_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        p_ZL13weight_memory_0_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (icmp_ln376_reg_685_pp0_iter3_reg == 1'd0))) begin
        p_ZL13weight_memory_0_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        p_ZL13weight_memory_1_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_1_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (icmp_ln376_1_reg_719_pp0_iter3_reg == 1'd0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_1_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        post_traces_last_spike_time_0_ce0_local = 1'b1;
    end else begin
        post_traces_last_spike_time_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        post_traces_last_spike_time_1_ce0_local = 1'b1;
    end else begin
        post_traces_last_spike_time_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        post_traces_trace_0_ce0_local = 1'b1;
    end else begin
        post_traces_trace_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        post_traces_trace_1_ce0_local = 1'b1;
    end else begin
        post_traces_trace_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    case (ap_CS_fsm)
        ap_ST_fsm_pp0_stage0 : begin
            if (((ap_idle_pp0_0to2 == 1'b1) & (1'b1 == ap_condition_exit_pp0_iter3_stage0))) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage0;
            end else if (((1'b0 == ap_block_pp0_stage0_subdone) & (ap_idle_pp0 == 1'b0))) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage1;
            end else begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage0;
            end
        end
        ap_ST_fsm_pp0_stage1 : begin
            if ((1'b0 == ap_block_pp0_stage1_subdone)) begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage0;
            end else begin
                ap_NS_fsm = ap_ST_fsm_pp0_stage1;
            end
        end
        default : begin
            ap_NS_fsm = 'bx;
        end
    endcase
end

assign add_ln367_fu_247_p2 = (ap_sig_allocacmp_j_1 + 9'd2);

assign ap_CS_fsm_pp0_stage0 = ap_CS_fsm[32'd0];

assign ap_CS_fsm_pp0_stage1 = ap_CS_fsm[32'd1];

assign ap_block_pp0_stage0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_11001 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_subdone = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage1 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage1_11001 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage1_subdone = ~(1'b1 == 1'b1);

assign ap_done = ap_done_sig;

assign ap_enable_pp0 = (ap_idle_pp0 ^ 1'b1);

assign ap_loop_exit_ready = ap_condition_exit_pp0_iter0_stage1;

assign ap_ready = ap_ready_sig;

assign bit_sel1_fu_474_p1 = p_ZL13weight_memory_1_q0;

assign bit_sel_fu_383_p1 = p_ZL13weight_memory_0_q0;

assign distance_1_fu_507_p3 = {{xor_ln383_1_fu_502_p2}, {trunc_ln383_1_reg_743}};

assign distance_fu_430_p3 = {{xor_ln383_fu_425_p2}, {trunc_ln383_reg_709}};

assign dt_1_fu_279_p2 = (current_time - post_traces_last_spike_time_1_q0);

assign dt_fu_258_p2 = (current_time - post_traces_last_spike_time_0_q0);

assign icmp_ln315_1_fu_365_p2 = ((post_t_trace_reg_657 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln315_fu_304_p2 = ((post_t_trace_1_reg_611 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln321_1_fu_294_p2 = ((tmp_55_fu_284_p4 != 12'd0) ? 1'b1 : 1'b0);

assign icmp_ln321_fu_273_p2 = ((tmp_54_fu_263_p4 != 12'd0) ? 1'b1 : 1'b0);

assign icmp_ln336_1_fu_551_p2 = (($signed(w_1_reg_748) < $signed(10'd896)) ? 1'b1 : 1'b0);

assign icmp_ln336_fu_486_p2 = (($signed(w_reg_723) < $signed(10'd896)) ? 1'b1 : 1'b0);

assign icmp_ln376_1_fu_416_p2 = ((post_trace_val_3_fu_408_p3 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln376_fu_359_p2 = ((post_trace_val_1_fu_351_p3 == 8'd0) ? 1'b1 : 1'b0);

assign lshr_ln9_fu_230_p4 = {{ap_sig_allocacmp_j_1[7:1]}};

assign mul_ln325_1_fu_377_p0 = mul_ln325_1_fu_377_p00;

assign mul_ln325_1_fu_377_p00 = EXP_DECAY_LUT_q0;

assign mul_ln325_1_fu_377_p1 = mul_ln325_1_fu_377_p10;

assign mul_ln325_1_fu_377_p10 = post_t_trace_reg_657;

assign mul_ln325_fu_316_p0 = mul_ln325_fu_316_p00;

assign mul_ln325_fu_316_p00 = EXP_DECAY_LUT_q0;

assign mul_ln325_fu_316_p1 = mul_ln325_fu_316_p10;

assign mul_ln325_fu_316_p10 = post_t_trace_1_reg_611;

assign mul_ln384_1_fu_521_p0 = mul_ln384_1_fu_521_p00;

assign mul_ln384_1_fu_521_p00 = distance_1_fu_507_p3;

assign mul_ln384_1_fu_521_p1 = mul_ln384_1_fu_521_p10;

assign mul_ln384_1_fu_521_p10 = post_trace_val_3_reg_714;

assign mul_ln384_fu_444_p0 = mul_ln384_fu_444_p00;

assign mul_ln384_fu_444_p00 = distance_fu_430_p3;

assign mul_ln384_fu_444_p1 = mul_ln384_fu_444_p10;

assign mul_ln384_fu_444_p10 = post_trace_val_1_reg_680;

assign or_ln321_1_fu_404_p2 = (icmp_ln321_1_reg_632_pp0_iter1_reg | icmp_ln315_1_reg_689);

assign or_ln321_fu_347_p2 = (icmp_ln321_reg_622_pp0_iter1_reg | icmp_ln315_reg_647);

assign p_ZL13weight_memory_0_address0 = zext_ln379_fu_332_p1;

assign p_ZL13weight_memory_0_address1 = p_ZL13weight_memory_0_addr_reg_668_pp0_iter3_reg;

assign p_ZL13weight_memory_0_ce0 = p_ZL13weight_memory_0_ce0_local;

assign p_ZL13weight_memory_0_ce1 = p_ZL13weight_memory_0_ce1_local;

assign p_ZL13weight_memory_0_d1 = select_ln335_fu_491_p3;

assign p_ZL13weight_memory_0_we1 = p_ZL13weight_memory_0_we1_local;

assign p_ZL13weight_memory_1_address0 = p_ZL13weight_memory_1_addr_reg_674;

assign p_ZL13weight_memory_1_address1 = p_ZL13weight_memory_1_addr_reg_674_pp0_iter3_reg;

assign p_ZL13weight_memory_1_ce0 = p_ZL13weight_memory_1_ce0_local;

assign p_ZL13weight_memory_1_ce1 = p_ZL13weight_memory_1_ce1_local;

assign p_ZL13weight_memory_1_d1 = select_ln335_1_fu_556_p3;

assign p_ZL13weight_memory_1_we1 = p_ZL13weight_memory_1_we1_local;

assign post_trace_val_1_fu_351_p3 = ((or_ln321_fu_347_p2[0:0] == 1'b1) ? 8'd0 : post_trace_val_fu_338_p4);

assign post_trace_val_2_fu_395_p4 = {{mul_ln325_1_reg_694[15:8]}};

assign post_trace_val_3_fu_408_p3 = ((or_ln321_1_fu_404_p2[0:0] == 1'b1) ? 8'd0 : post_trace_val_2_fu_395_p4);

assign post_trace_val_fu_338_p4 = {{mul_ln325_reg_652[15:8]}};

assign post_traces_last_spike_time_0_address0 = zext_ln367_fu_240_p1;

assign post_traces_last_spike_time_0_ce0 = post_traces_last_spike_time_0_ce0_local;

assign post_traces_last_spike_time_1_address0 = zext_ln367_fu_240_p1;

assign post_traces_last_spike_time_1_ce0 = post_traces_last_spike_time_1_ce0_local;

assign post_traces_trace_0_address0 = zext_ln367_fu_240_p1;

assign post_traces_trace_0_ce0 = post_traces_trace_0_ce0_local;

assign post_traces_trace_1_address0 = zext_ln367_reg_591;

assign post_traces_trace_1_ce0 = post_traces_trace_1_ce0_local;

assign select_ln335_1_fu_556_p3 = ((icmp_ln336_1_fu_551_p2[0:0] == 1'b1) ? 8'd128 : trunc_ln337_1_reg_753);

assign select_ln335_fu_491_p3 = ((icmp_ln336_fu_486_p2[0:0] == 1'b1) ? 8'd128 : trunc_ln337_reg_728);

assign sext_ln383_1_fu_499_p1 = current_w_1_reg_733;

assign sext_ln383_fu_422_p1 = current_w_reg_699;

assign tmp_34_fu_450_p4 = {{mul_ln384_fu_444_p2[15:8]}};

assign tmp_35_fu_527_p4 = {{mul_ln384_1_fu_521_p2[15:8]}};

assign tmp_54_fu_263_p4 = {{dt_fu_258_p2[15:4]}};

assign tmp_55_fu_284_p4 = {{dt_1_fu_279_p2[15:4]}};

assign tmp_fu_222_p3 = ap_sig_allocacmp_j_1[32'd8];

assign tmp_s_fu_326_p3 = {{pre_id}, {lshr_ln9_reg_586_pp0_iter1_reg}};

assign trunc_ln337_1_fu_547_p1 = w_1_fu_541_p2[7:0];

assign trunc_ln337_fu_470_p1 = w_fu_464_p2[7:0];

assign trunc_ln383_1_fu_482_p0 = p_ZL13weight_memory_1_q0;

assign trunc_ln383_1_fu_482_p1 = trunc_ln383_1_fu_482_p0[6:0];

assign trunc_ln383_fu_391_p0 = p_ZL13weight_memory_0_q0;

assign trunc_ln383_fu_391_p1 = trunc_ln383_fu_391_p0[6:0];

assign w_1_fu_541_p2 = ($signed(sext_ln383_1_fu_499_p1) - $signed(zext_ln387_1_fu_537_p1));

assign w_fu_464_p2 = ($signed(sext_ln383_fu_422_p1) - $signed(zext_ln387_fu_460_p1));

assign xor_ln383_1_fu_502_p2 = (bit_sel1_reg_738 ^ 1'd1);

assign xor_ln383_fu_425_p2 = (bit_sel_reg_704 ^ 1'd1);

assign zext_ln325_1_fu_300_p1 = dt_reg_617;

assign zext_ln325_4_fu_322_p1 = dt_1_reg_627;

assign zext_ln367_fu_240_p1 = lshr_ln9_fu_230_p4;

assign zext_ln379_fu_332_p1 = tmp_s_fu_326_p3;

assign zext_ln387_1_fu_537_p1 = tmp_35_fu_527_p4;

assign zext_ln387_fu_460_p1 = tmp_34_fu_450_p4;

always @ (posedge ap_clk) begin
    zext_ln367_reg_591[63:7] <= 57'b000000000000000000000000000000000000000000000000000000000;
end

endmodule 
