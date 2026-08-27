





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_process_post_spike_aer_Pipeline_LTP_LOOP (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        lshr_ln,
        current_time,
        empty,
        pre_traces_trace_1_address0,
        pre_traces_trace_1_ce0,
        pre_traces_trace_1_q0,
        pre_traces_last_spike_time_1_address0,
        pre_traces_last_spike_time_1_ce0,
        pre_traces_last_spike_time_1_q0,
        pre_traces_trace_0_address0,
        pre_traces_trace_0_ce0,
        pre_traces_trace_0_q0,
        pre_traces_last_spike_time_0_address0,
        pre_traces_last_spike_time_0_ce0,
        pre_traces_last_spike_time_0_q0,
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
input  [6:0] lshr_ln;
input  [15:0] current_time;
input  [0:0] empty;
output  [6:0] pre_traces_trace_1_address0;
output   pre_traces_trace_1_ce0;
input  [7:0] pre_traces_trace_1_q0;
output  [6:0] pre_traces_last_spike_time_1_address0;
output   pre_traces_last_spike_time_1_ce0;
input  [15:0] pre_traces_last_spike_time_1_q0;
output  [6:0] pre_traces_trace_0_address0;
output   pre_traces_trace_0_ce0;
input  [7:0] pre_traces_trace_0_q0;
output  [6:0] pre_traces_last_spike_time_0_address0;
output   pre_traces_last_spike_time_0_ce0;
input  [15:0] pre_traces_last_spike_time_0_q0;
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
reg   [0:0] tmp_58_reg_634;
reg    ap_condition_exit_pp0_iter0_stage1;
wire    ap_loop_exit_ready;
reg    ap_ready_int;
wire   [7:0] EXP_DECAY_LUT_q0;
wire   [0:0] tmp_57_reg_616;
wire    ap_block_pp0_stage0_11001;
wire   [0:0] tmp_58_fu_249_p3;
reg   [0:0] tmp_58_reg_634_pp0_iter1_reg;
reg   [0:0] tmp_58_reg_634_pp0_iter2_reg;
wire   [7:0] trunc_ln418_fu_257_p1;
reg   [7:0] trunc_ln418_reg_638;
reg   [7:0] trunc_ln418_reg_638_pp0_iter1_reg;
wire   [6:0] lshr_ln1_fu_261_p4;
reg   [6:0] lshr_ln1_reg_643;
reg   [6:0] lshr_ln1_reg_643_pp0_iter1_reg;
reg   [6:0] lshr_ln1_reg_643_pp0_iter2_reg;
wire   [63:0] zext_ln418_fu_271_p1;
reg   [63:0] zext_ln418_reg_648;
reg   [7:0] pre_t_trace_1_reg_668;
wire    ap_block_pp0_stage1_11001;
wire   [15:0] dt_fu_289_p2;
reg   [15:0] dt_reg_674;
wire   [0:0] icmp_ln321_fu_304_p2;
reg   [0:0] icmp_ln321_reg_679;
reg   [0:0] icmp_ln321_reg_679_pp0_iter1_reg;
wire   [15:0] dt_2_fu_310_p2;
reg   [15:0] dt_2_reg_684;
wire   [0:0] icmp_ln321_2_fu_325_p2;
reg   [0:0] icmp_ln321_2_reg_689;
reg   [0:0] icmp_ln321_2_reg_689_pp0_iter1_reg;
wire   [0:0] icmp_ln315_fu_335_p2;
reg   [0:0] icmp_ln315_reg_704;
wire   [15:0] mul_ln325_fu_347_p2;
reg   [15:0] mul_ln325_reg_709;
reg   [7:0] pre_t_trace_reg_714;
reg   [14:0] p_ZL13weight_memory_0_addr_reg_725;
reg   [14:0] p_ZL13weight_memory_0_addr_reg_725_pp0_iter3_reg;
reg   [14:0] p_ZL13weight_memory_1_addr_reg_731;
reg   [14:0] p_ZL13weight_memory_1_addr_reg_731_pp0_iter3_reg;
wire   [7:0] pre_trace_val_1_fu_382_p3;
reg   [7:0] pre_trace_val_1_reg_737;
wire   [0:0] icmp_ln427_fu_390_p2;
reg   [0:0] icmp_ln427_reg_742;
reg   [0:0] icmp_ln427_reg_742_pp0_iter3_reg;
wire   [0:0] icmp_ln315_2_fu_396_p2;
reg   [0:0] icmp_ln315_2_reg_746;
wire   [15:0] mul_ln325_2_fu_408_p2;
reg   [15:0] mul_ln325_2_reg_751;
wire  signed [7:0] current_w_fu_414_p3;
reg  signed [7:0] current_w_reg_756;
wire   [7:0] distance_fu_421_p2;
reg   [7:0] distance_reg_762;
reg   [14:0] p_ZL13weight_memory_0_addr_4_reg_767;
reg   [14:0] p_ZL13weight_memory_0_addr_4_reg_767_pp0_iter3_reg;
reg   [14:0] p_ZL13weight_memory_1_addr_4_reg_773;
reg   [14:0] p_ZL13weight_memory_1_addr_4_reg_773_pp0_iter3_reg;
wire   [7:0] pre_trace_val_3_fu_454_p3;
reg   [7:0] pre_trace_val_3_reg_779;
wire   [0:0] icmp_ln427_1_fu_462_p2;
reg   [0:0] icmp_ln427_1_reg_784;
reg   [0:0] icmp_ln427_1_reg_784_pp0_iter3_reg;
wire   [7:0] add_ln438_fu_497_p2;
reg   [7:0] add_ln438_reg_788;
reg   [2:0] tmp_60_reg_793;
wire  signed [7:0] current_w_2_fu_518_p3;
reg  signed [7:0] current_w_2_reg_798;
wire   [7:0] distance_2_fu_525_p2;
reg   [7:0] distance_2_reg_804;
wire   [7:0] add_ln438_2_fu_574_p2;
reg   [7:0] add_ln438_2_reg_809;
reg   [2:0] tmp_62_reg_814;
wire    ap_block_pp0_stage0_subdone;
wire    ap_block_pp0_stage0;
wire   [63:0] zext_ln325_6_fu_331_p1;
wire   [63:0] zext_ln325_9_fu_353_p1;
wire    ap_block_pp0_stage1;
wire   [63:0] zext_ln430_fu_363_p1;
wire   [63:0] zext_ln430_1_fu_435_p1;
reg   [8:0] i_fu_96;
wire   [8:0] add_ln418_fu_278_p2;
wire    ap_loop_init;
reg   [8:0] ap_sig_allocacmp_i_5;
reg    pre_traces_trace_0_ce0_local;
reg    pre_traces_last_spike_time_0_ce0_local;
reg    pre_traces_last_spike_time_1_ce0_local;
reg    EXP_DECAY_LUT_ce0_local;
reg   [3:0] EXP_DECAY_LUT_address0_local;
reg    pre_traces_trace_1_ce0_local;
reg    p_ZL13weight_memory_0_ce0_local;
reg   [14:0] p_ZL13weight_memory_0_address0_local;
reg    p_ZL13weight_memory_0_we1_local;
reg   [7:0] p_ZL13weight_memory_0_d1_local;
wire   [7:0] select_ln335_fu_536_p3;
reg    p_ZL13weight_memory_0_ce1_local;
reg   [14:0] p_ZL13weight_memory_0_address1_local;
wire   [7:0] select_ln335_2_fu_600_p3;
reg    p_ZL13weight_memory_1_ce0_local;
reg   [14:0] p_ZL13weight_memory_1_address0_local;
reg    p_ZL13weight_memory_1_we1_local;
reg   [7:0] p_ZL13weight_memory_1_d1_local;
reg    p_ZL13weight_memory_1_ce1_local;
reg   [14:0] p_ZL13weight_memory_1_address1_local;
wire   [11:0] tmp_59_fu_294_p4;
wire   [11:0] tmp_61_fu_315_p4;
wire   [7:0] mul_ln325_fu_347_p0;
wire   [7:0] mul_ln325_fu_347_p1;
wire   [14:0] tmp_fu_357_p3;
wire   [0:0] or_ln321_fu_378_p2;
wire   [7:0] pre_trace_val_fu_369_p4;
wire   [7:0] mul_ln325_2_fu_408_p0;
wire   [7:0] mul_ln325_2_fu_408_p1;
wire   [14:0] tmp_36_fu_427_p4;
wire   [0:0] or_ln321_2_fu_450_p2;
wire   [7:0] pre_trace_val_2_fu_441_p4;
wire   [7:0] mul_ln435_fu_477_p0;
wire   [7:0] mul_ln435_fu_477_p1;
wire   [15:0] mul_ln435_fu_477_p2;
wire   [7:0] tmp_s_fu_483_p4;
wire   [9:0] zext_ln435_4_fu_493_p1;
wire  signed [9:0] sext_ln434_fu_468_p1;
wire   [9:0] w_fu_502_p2;
wire   [0:0] icmp_ln335_fu_531_p2;
wire   [7:0] mul_ln435_1_fu_554_p0;
wire   [7:0] mul_ln435_1_fu_554_p1;
wire   [15:0] mul_ln435_1_fu_554_p2;
wire   [7:0] tmp_37_fu_560_p4;
wire   [9:0] zext_ln435_5_fu_570_p1;
wire  signed [9:0] sext_ln434_1_fu_545_p1;
wire   [9:0] w_2_fu_579_p2;
wire   [0:0] icmp_ln335_1_fu_595_p2;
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
wire   [15:0] mul_ln325_2_fu_408_p00;
wire   [15:0] mul_ln325_2_fu_408_p10;
wire   [15:0] mul_ln325_fu_347_p00;
wire   [15:0] mul_ln325_fu_347_p10;
wire   [15:0] mul_ln435_1_fu_554_p00;
wire   [15:0] mul_ln435_1_fu_554_p10;
wire   [15:0] mul_ln435_fu_477_p00;
wire   [15:0] mul_ln435_fu_477_p10;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 2'd1;
#0 ap_enable_reg_pp0_iter1 = 1'b0;
#0 ap_enable_reg_pp0_iter2 = 1'b0;
#0 ap_enable_reg_pp0_iter3 = 1'b0;
#0 ap_enable_reg_pp0_iter4 = 1'b0;
#0 ap_enable_reg_pp0_iter0_reg = 1'b0;
#0 i_fu_96 = 9'd0;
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
mul_8ns_8ns_16_1_1_U116(
    .din0(mul_ln325_fu_347_p0),
    .din1(mul_ln325_fu_347_p1),
    .dout(mul_ln325_fu_347_p2)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U117(
    .din0(mul_ln325_2_fu_408_p0),
    .din1(mul_ln325_2_fu_408_p1),
    .dout(mul_ln325_2_fu_408_p2)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U118(
    .din0(mul_ln435_fu_477_p0),
    .din1(mul_ln435_fu_477_p1),
    .dout(mul_ln435_fu_477_p2)
);

snn_top_hls_mul_8ns_8ns_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8ns_8ns_16_1_1_U119(
    .din0(mul_ln435_1_fu_554_p0),
    .din1(mul_ln435_1_fu_554_p1),
    .dout(mul_ln435_1_fu_554_p2)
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
        if (((ap_enable_reg_pp0_iter0 == 1'b1) & (tmp_58_fu_249_p3 == 1'd0))) begin
            i_fu_96 <= add_ln418_fu_278_p2;
        end else if ((ap_loop_init == 1'b1)) begin
            i_fu_96 <= 9'd0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage1_11001) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        add_ln438_2_reg_809 <= add_ln438_2_fu_574_p2;
        current_w_reg_756 <= current_w_fu_414_p3;
        distance_reg_762 <= distance_fu_421_p2;
        dt_2_reg_684 <= dt_2_fu_310_p2;
        dt_reg_674 <= dt_fu_289_p2;
        icmp_ln315_reg_704 <= icmp_ln315_fu_335_p2;
        icmp_ln321_2_reg_689 <= icmp_ln321_2_fu_325_p2;
        icmp_ln321_2_reg_689_pp0_iter1_reg <= icmp_ln321_2_reg_689;
        icmp_ln321_reg_679 <= icmp_ln321_fu_304_p2;
        icmp_ln321_reg_679_pp0_iter1_reg <= icmp_ln321_reg_679;
        icmp_ln427_1_reg_784 <= icmp_ln427_1_fu_462_p2;
        icmp_ln427_1_reg_784_pp0_iter3_reg <= icmp_ln427_1_reg_784;
        mul_ln325_reg_709 <= mul_ln325_fu_347_p2;
        p_ZL13weight_memory_0_addr_4_reg_767[6 : 0] <= zext_ln430_1_fu_435_p1[6 : 0];
p_ZL13weight_memory_0_addr_4_reg_767[14 : 8] <= zext_ln430_1_fu_435_p1[14 : 8];
        p_ZL13weight_memory_0_addr_4_reg_767_pp0_iter3_reg[6 : 0] <= p_ZL13weight_memory_0_addr_4_reg_767[6 : 0];
p_ZL13weight_memory_0_addr_4_reg_767_pp0_iter3_reg[14 : 8] <= p_ZL13weight_memory_0_addr_4_reg_767[14 : 8];
        p_ZL13weight_memory_1_addr_4_reg_773[6 : 0] <= zext_ln430_1_fu_435_p1[6 : 0];
p_ZL13weight_memory_1_addr_4_reg_773[14 : 8] <= zext_ln430_1_fu_435_p1[14 : 8];
        p_ZL13weight_memory_1_addr_4_reg_773_pp0_iter3_reg[6 : 0] <= p_ZL13weight_memory_1_addr_4_reg_773[6 : 0];
p_ZL13weight_memory_1_addr_4_reg_773_pp0_iter3_reg[14 : 8] <= p_ZL13weight_memory_1_addr_4_reg_773[14 : 8];
        pre_t_trace_1_reg_668 <= pre_traces_trace_0_q0;
        pre_t_trace_reg_714 <= pre_traces_trace_1_q0;
        pre_trace_val_3_reg_779 <= pre_trace_val_3_fu_454_p3;
        tmp_62_reg_814 <= {{w_2_fu_579_p2[9:7]}};
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        add_ln438_reg_788 <= add_ln438_fu_497_p2;
        current_w_2_reg_798 <= current_w_2_fu_518_p3;
        distance_2_reg_804 <= distance_2_fu_525_p2;
        icmp_ln315_2_reg_746 <= icmp_ln315_2_fu_396_p2;
        icmp_ln427_reg_742 <= icmp_ln427_fu_390_p2;
        icmp_ln427_reg_742_pp0_iter3_reg <= icmp_ln427_reg_742;
        lshr_ln1_reg_643 <= {{ap_sig_allocacmp_i_5[7:1]}};
        lshr_ln1_reg_643_pp0_iter1_reg <= lshr_ln1_reg_643;
        lshr_ln1_reg_643_pp0_iter2_reg <= lshr_ln1_reg_643_pp0_iter1_reg;
        mul_ln325_2_reg_751 <= mul_ln325_2_fu_408_p2;
        p_ZL13weight_memory_0_addr_reg_725 <= zext_ln430_fu_363_p1;
        p_ZL13weight_memory_0_addr_reg_725_pp0_iter3_reg <= p_ZL13weight_memory_0_addr_reg_725;
        p_ZL13weight_memory_1_addr_reg_731 <= zext_ln430_fu_363_p1;
        p_ZL13weight_memory_1_addr_reg_731_pp0_iter3_reg <= p_ZL13weight_memory_1_addr_reg_731;
        pre_trace_val_1_reg_737 <= pre_trace_val_1_fu_382_p3;
        tmp_58_reg_634 <= ap_sig_allocacmp_i_5[32'd8];
        tmp_58_reg_634_pp0_iter1_reg <= tmp_58_reg_634;
        tmp_58_reg_634_pp0_iter2_reg <= tmp_58_reg_634_pp0_iter1_reg;
        tmp_60_reg_793 <= {{w_fu_502_p2[9:7]}};
        trunc_ln418_reg_638 <= trunc_ln418_fu_257_p1;
        trunc_ln418_reg_638_pp0_iter1_reg <= trunc_ln418_reg_638;
        zext_ln418_reg_648[6 : 0] <= zext_ln418_fu_271_p1[6 : 0];
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter1 == 1'b1)) begin
        if (((1'b0 == ap_block_pp0_stage1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            EXP_DECAY_LUT_address0_local = zext_ln325_9_fu_353_p1;
        end else if (((1'b0 == ap_block_pp0_stage0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
            EXP_DECAY_LUT_address0_local = zext_ln325_6_fu_331_p1;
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
    if (((tmp_58_reg_634 == 1'd1) & (ap_enable_reg_pp0_iter0_reg == 1'b1) & (1'b0 == ap_block_pp0_stage1_subdone) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        ap_condition_exit_pp0_iter0_stage1 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter0_stage1 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (tmp_58_reg_634_pp0_iter2_reg == 1'd1))) begin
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
        ap_sig_allocacmp_i_5 = 9'd0;
    end else begin
        ap_sig_allocacmp_i_5 = i_fu_96;
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter2 == 1'b1)) begin
        if (((1'b0 == ap_block_pp0_stage1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            p_ZL13weight_memory_0_address0_local = zext_ln430_1_fu_435_p1;
        end else if (((1'b0 == ap_block_pp0_stage0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
            p_ZL13weight_memory_0_address0_local = zext_ln430_fu_363_p1;
        end else begin
            p_ZL13weight_memory_0_address0_local = 'bx;
        end
    end else begin
        p_ZL13weight_memory_0_address0_local = 'bx;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_0_address1_local = p_ZL13weight_memory_0_addr_4_reg_767_pp0_iter3_reg;
    end else if (((1'b0 == ap_block_pp0_stage1) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        p_ZL13weight_memory_0_address1_local = p_ZL13weight_memory_0_addr_reg_725_pp0_iter3_reg;
    end else begin
        p_ZL13weight_memory_0_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0)))) begin
        p_ZL13weight_memory_0_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0)))) begin
        p_ZL13weight_memory_0_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_0_d1_local = select_ln335_2_fu_600_p3;
    end else if (((1'b0 == ap_block_pp0_stage1) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        p_ZL13weight_memory_0_d1_local = select_ln335_fu_536_p3;
    end else begin
        p_ZL13weight_memory_0_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (icmp_ln427_reg_742_pp0_iter3_reg == 1'd0) & (tmp_57_reg_616 == 1'd0)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (icmp_ln427_1_reg_784_pp0_iter3_reg == 1'd0) & (1'b1 == ap_CS_fsm_pp0_stage0) & (tmp_57_reg_616 == 1'd0)))) begin
        p_ZL13weight_memory_0_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if ((ap_enable_reg_pp0_iter2 == 1'b1)) begin
        if (((1'b0 == ap_block_pp0_stage1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
            p_ZL13weight_memory_1_address0_local = zext_ln430_1_fu_435_p1;
        end else if (((1'b0 == ap_block_pp0_stage0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
            p_ZL13weight_memory_1_address0_local = zext_ln430_fu_363_p1;
        end else begin
            p_ZL13weight_memory_1_address0_local = 'bx;
        end
    end else begin
        p_ZL13weight_memory_1_address0_local = 'bx;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_1_address1_local = p_ZL13weight_memory_1_addr_4_reg_773_pp0_iter3_reg;
    end else if (((1'b0 == ap_block_pp0_stage1) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        p_ZL13weight_memory_1_address1_local = p_ZL13weight_memory_1_addr_reg_731_pp0_iter3_reg;
    end else begin
        p_ZL13weight_memory_1_address1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0)))) begin
        p_ZL13weight_memory_1_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0)))) begin
        p_ZL13weight_memory_1_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0) & (ap_enable_reg_pp0_iter4 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL13weight_memory_1_d1_local = select_ln335_2_fu_600_p3;
    end else if (((1'b0 == ap_block_pp0_stage1) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1))) begin
        p_ZL13weight_memory_1_d1_local = select_ln335_fu_536_p3;
    end else begin
        p_ZL13weight_memory_1_d1_local = 'bx;
    end
end

always @ (*) begin
    if ((((1'b0 == ap_block_pp0_stage1_11001) & (ap_enable_reg_pp0_iter3 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage1) & (icmp_ln427_reg_742_pp0_iter3_reg == 1'd0) & (tmp_57_reg_616 == 1'd1)) | ((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (icmp_ln427_1_reg_784_pp0_iter3_reg == 1'd0) & (1'b1 == ap_CS_fsm_pp0_stage0) & (tmp_57_reg_616 == 1'd1)))) begin
        p_ZL13weight_memory_1_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        pre_traces_last_spike_time_0_ce0_local = 1'b1;
    end else begin
        pre_traces_last_spike_time_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        pre_traces_last_spike_time_1_ce0_local = 1'b1;
    end else begin
        pre_traces_last_spike_time_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        pre_traces_trace_0_ce0_local = 1'b1;
    end else begin
        pre_traces_trace_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter1 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        pre_traces_trace_1_ce0_local = 1'b1;
    end else begin
        pre_traces_trace_1_ce0_local = 1'b0;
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

assign add_ln418_fu_278_p2 = (ap_sig_allocacmp_i_5 + 9'd2);

assign add_ln438_2_fu_574_p2 = ($signed(tmp_37_fu_560_p4) + $signed(current_w_2_reg_798));

assign add_ln438_fu_497_p2 = ($signed(tmp_s_fu_483_p4) + $signed(current_w_reg_756));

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

assign current_w_2_fu_518_p3 = ((empty[0:0] == 1'b1) ? p_ZL13weight_memory_1_q0 : p_ZL13weight_memory_0_q0);

assign current_w_fu_414_p3 = ((empty[0:0] == 1'b1) ? p_ZL13weight_memory_1_q0 : p_ZL13weight_memory_0_q0);

assign distance_2_fu_525_p2 = ($signed(8'd127) - $signed(current_w_2_fu_518_p3));

assign distance_fu_421_p2 = ($signed(8'd127) - $signed(current_w_fu_414_p3));

assign dt_2_fu_310_p2 = (current_time - pre_traces_last_spike_time_1_q0);

assign dt_fu_289_p2 = (current_time - pre_traces_last_spike_time_0_q0);

assign icmp_ln315_2_fu_396_p2 = ((pre_t_trace_reg_714 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln315_fu_335_p2 = ((pre_t_trace_1_reg_668 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln321_2_fu_325_p2 = ((tmp_61_fu_315_p4 != 12'd0) ? 1'b1 : 1'b0);

assign icmp_ln321_fu_304_p2 = ((tmp_59_fu_294_p4 != 12'd0) ? 1'b1 : 1'b0);

assign icmp_ln335_1_fu_595_p2 = (($signed(tmp_62_reg_814) > $signed(3'd0)) ? 1'b1 : 1'b0);

assign icmp_ln335_fu_531_p2 = (($signed(tmp_60_reg_793) > $signed(3'd0)) ? 1'b1 : 1'b0);

assign icmp_ln427_1_fu_462_p2 = ((pre_trace_val_3_fu_454_p3 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln427_fu_390_p2 = ((pre_trace_val_1_fu_382_p3 == 8'd0) ? 1'b1 : 1'b0);

assign lshr_ln1_fu_261_p4 = {{ap_sig_allocacmp_i_5[7:1]}};

assign mul_ln325_2_fu_408_p0 = mul_ln325_2_fu_408_p00;

assign mul_ln325_2_fu_408_p00 = EXP_DECAY_LUT_q0;

assign mul_ln325_2_fu_408_p1 = mul_ln325_2_fu_408_p10;

assign mul_ln325_2_fu_408_p10 = pre_t_trace_reg_714;

assign mul_ln325_fu_347_p0 = mul_ln325_fu_347_p00;

assign mul_ln325_fu_347_p00 = EXP_DECAY_LUT_q0;

assign mul_ln325_fu_347_p1 = mul_ln325_fu_347_p10;

assign mul_ln325_fu_347_p10 = pre_t_trace_1_reg_668;

assign mul_ln435_1_fu_554_p0 = mul_ln435_1_fu_554_p00;

assign mul_ln435_1_fu_554_p00 = distance_2_reg_804;

assign mul_ln435_1_fu_554_p1 = mul_ln435_1_fu_554_p10;

assign mul_ln435_1_fu_554_p10 = pre_trace_val_3_reg_779;

assign mul_ln435_fu_477_p0 = mul_ln435_fu_477_p00;

assign mul_ln435_fu_477_p00 = distance_reg_762;

assign mul_ln435_fu_477_p1 = mul_ln435_fu_477_p10;

assign mul_ln435_fu_477_p10 = pre_trace_val_1_reg_737;

assign or_ln321_2_fu_450_p2 = (icmp_ln321_2_reg_689_pp0_iter1_reg | icmp_ln315_2_reg_746);

assign or_ln321_fu_378_p2 = (icmp_ln321_reg_679_pp0_iter1_reg | icmp_ln315_reg_704);

assign p_ZL13weight_memory_0_address0 = p_ZL13weight_memory_0_address0_local;

assign p_ZL13weight_memory_0_address1 = p_ZL13weight_memory_0_address1_local;

assign p_ZL13weight_memory_0_ce0 = p_ZL13weight_memory_0_ce0_local;

assign p_ZL13weight_memory_0_ce1 = p_ZL13weight_memory_0_ce1_local;

assign p_ZL13weight_memory_0_d1 = p_ZL13weight_memory_0_d1_local;

assign p_ZL13weight_memory_0_we1 = p_ZL13weight_memory_0_we1_local;

assign p_ZL13weight_memory_1_address0 = p_ZL13weight_memory_1_address0_local;

assign p_ZL13weight_memory_1_address1 = p_ZL13weight_memory_1_address1_local;

assign p_ZL13weight_memory_1_ce0 = p_ZL13weight_memory_1_ce0_local;

assign p_ZL13weight_memory_1_ce1 = p_ZL13weight_memory_1_ce1_local;

assign p_ZL13weight_memory_1_d1 = p_ZL13weight_memory_1_d1_local;

assign p_ZL13weight_memory_1_we1 = p_ZL13weight_memory_1_we1_local;

assign pre_trace_val_1_fu_382_p3 = ((or_ln321_fu_378_p2[0:0] == 1'b1) ? 8'd0 : pre_trace_val_fu_369_p4);

assign pre_trace_val_2_fu_441_p4 = {{mul_ln325_2_reg_751[15:8]}};

assign pre_trace_val_3_fu_454_p3 = ((or_ln321_2_fu_450_p2[0:0] == 1'b1) ? 8'd0 : pre_trace_val_2_fu_441_p4);

assign pre_trace_val_fu_369_p4 = {{mul_ln325_reg_709[15:8]}};

assign pre_traces_last_spike_time_0_address0 = zext_ln418_fu_271_p1;

assign pre_traces_last_spike_time_0_ce0 = pre_traces_last_spike_time_0_ce0_local;

assign pre_traces_last_spike_time_1_address0 = zext_ln418_fu_271_p1;

assign pre_traces_last_spike_time_1_ce0 = pre_traces_last_spike_time_1_ce0_local;

assign pre_traces_trace_0_address0 = zext_ln418_fu_271_p1;

assign pre_traces_trace_0_ce0 = pre_traces_trace_0_ce0_local;

assign pre_traces_trace_1_address0 = zext_ln418_reg_648;

assign pre_traces_trace_1_ce0 = pre_traces_trace_1_ce0_local;

assign select_ln335_2_fu_600_p3 = ((icmp_ln335_1_fu_595_p2[0:0] == 1'b1) ? 8'd127 : add_ln438_2_reg_809);

assign select_ln335_fu_536_p3 = ((icmp_ln335_fu_531_p2[0:0] == 1'b1) ? 8'd127 : add_ln438_reg_788);

assign sext_ln434_1_fu_545_p1 = current_w_2_reg_798;

assign sext_ln434_fu_468_p1 = current_w_reg_756;

assign tmp_36_fu_427_p4 = {{{lshr_ln1_reg_643_pp0_iter2_reg}, {1'd1}}, {lshr_ln}};

assign tmp_37_fu_560_p4 = {{mul_ln435_1_fu_554_p2[15:8]}};

assign tmp_57_reg_616 = empty;

assign tmp_58_fu_249_p3 = ap_sig_allocacmp_i_5[32'd8];

assign tmp_59_fu_294_p4 = {{dt_fu_289_p2[15:4]}};

assign tmp_61_fu_315_p4 = {{dt_2_fu_310_p2[15:4]}};

assign tmp_fu_357_p3 = {{trunc_ln418_reg_638_pp0_iter1_reg}, {lshr_ln}};

assign tmp_s_fu_483_p4 = {{mul_ln435_fu_477_p2[15:8]}};

assign trunc_ln418_fu_257_p1 = ap_sig_allocacmp_i_5[7:0];

assign w_2_fu_579_p2 = ($signed(zext_ln435_5_fu_570_p1) + $signed(sext_ln434_1_fu_545_p1));

assign w_fu_502_p2 = ($signed(zext_ln435_4_fu_493_p1) + $signed(sext_ln434_fu_468_p1));

assign zext_ln325_6_fu_331_p1 = dt_reg_674;

assign zext_ln325_9_fu_353_p1 = dt_2_reg_684;

assign zext_ln418_fu_271_p1 = lshr_ln1_fu_261_p4;

assign zext_ln430_1_fu_435_p1 = tmp_36_fu_427_p4;

assign zext_ln430_fu_363_p1 = tmp_fu_357_p3;

assign zext_ln435_4_fu_493_p1 = tmp_s_fu_483_p4;

assign zext_ln435_5_fu_570_p1 = tmp_37_fu_560_p4;

always @ (posedge ap_clk) begin
    zext_ln418_reg_648[63:7] <= 57'b000000000000000000000000000000000000000000000000000000000;
    p_ZL13weight_memory_0_addr_4_reg_767[7] <= 1'b1;
    p_ZL13weight_memory_0_addr_4_reg_767_pp0_iter3_reg[7] <= 1'b1;
    p_ZL13weight_memory_1_addr_4_reg_773[7] <= 1'b1;
    p_ZL13weight_memory_1_addr_4_reg_773_pp0_iter3_reg[7] <= 1'b1;
end

endmodule 
