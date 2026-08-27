





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_snn_top_hls_Pipeline_RESET_TRACES (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        pre_traces_trace_0_address1,
        pre_traces_trace_0_ce1,
        pre_traces_trace_0_we1,
        pre_traces_trace_0_d1,
        pre_traces_last_spike_time_0_address1,
        pre_traces_last_spike_time_0_ce1,
        pre_traces_last_spike_time_0_we1,
        pre_traces_last_spike_time_0_d1,
        post_traces_trace_0_address1,
        post_traces_trace_0_ce1,
        post_traces_trace_0_we1,
        post_traces_trace_0_d1,
        post_traces_last_spike_time_0_address1,
        post_traces_last_spike_time_0_ce1,
        post_traces_last_spike_time_0_we1,
        post_traces_last_spike_time_0_d1,
        pre_traces_trace_1_address1,
        pre_traces_trace_1_ce1,
        pre_traces_trace_1_we1,
        pre_traces_trace_1_d1,
        pre_traces_last_spike_time_1_address1,
        pre_traces_last_spike_time_1_ce1,
        pre_traces_last_spike_time_1_we1,
        pre_traces_last_spike_time_1_d1,
        post_traces_trace_1_address1,
        post_traces_trace_1_ce1,
        post_traces_trace_1_we1,
        post_traces_trace_1_d1,
        post_traces_last_spike_time_1_address1,
        post_traces_last_spike_time_1_ce1,
        post_traces_last_spike_time_1_we1,
        post_traces_last_spike_time_1_d1
);

parameter    ap_ST_fsm_state1 = 1'd1;

input   ap_clk;
input   ap_rst;
input   ap_start;
output   ap_done;
output   ap_idle;
output   ap_ready;
output  [6:0] pre_traces_trace_0_address1;
output   pre_traces_trace_0_ce1;
output   pre_traces_trace_0_we1;
output  [7:0] pre_traces_trace_0_d1;
output  [6:0] pre_traces_last_spike_time_0_address1;
output   pre_traces_last_spike_time_0_ce1;
output   pre_traces_last_spike_time_0_we1;
output  [15:0] pre_traces_last_spike_time_0_d1;
output  [6:0] post_traces_trace_0_address1;
output   post_traces_trace_0_ce1;
output   post_traces_trace_0_we1;
output  [7:0] post_traces_trace_0_d1;
output  [6:0] post_traces_last_spike_time_0_address1;
output   post_traces_last_spike_time_0_ce1;
output   post_traces_last_spike_time_0_we1;
output  [15:0] post_traces_last_spike_time_0_d1;
output  [6:0] pre_traces_trace_1_address1;
output   pre_traces_trace_1_ce1;
output   pre_traces_trace_1_we1;
output  [7:0] pre_traces_trace_1_d1;
output  [6:0] pre_traces_last_spike_time_1_address1;
output   pre_traces_last_spike_time_1_ce1;
output   pre_traces_last_spike_time_1_we1;
output  [15:0] pre_traces_last_spike_time_1_d1;
output  [6:0] post_traces_trace_1_address1;
output   post_traces_trace_1_ce1;
output   post_traces_trace_1_we1;
output  [7:0] post_traces_trace_1_d1;
output  [6:0] post_traces_last_spike_time_1_address1;
output   post_traces_last_spike_time_1_ce1;
output   post_traces_last_spike_time_1_we1;
output  [15:0] post_traces_last_spike_time_1_d1;

reg ap_idle;

(* fsm_encoding = "none" *) reg   [0:0] ap_CS_fsm;
wire    ap_CS_fsm_state1;
reg    ap_block_state1_pp0_stage0_iter0;
wire   [0:0] icmp_ln730_fu_216_p2;
reg    ap_condition_exit_pp0_iter0_stage0;
wire    ap_loop_exit_ready;
reg    ap_ready_int;
wire   [63:0] zext_ln732_fu_242_p1;
reg   [8:0] i_1_fu_60;
wire   [8:0] add_ln730_fu_222_p2;
wire    ap_loop_init;
reg   [8:0] ap_sig_allocacmp_i;
reg    pre_traces_trace_0_we1_local;
wire   [0:0] trunc_ln730_fu_228_p1;
reg    pre_traces_trace_0_ce1_local;
reg    pre_traces_last_spike_time_0_we1_local;
reg    pre_traces_last_spike_time_0_ce1_local;
reg    post_traces_trace_0_we1_local;
reg    post_traces_trace_0_ce1_local;
reg    post_traces_last_spike_time_0_we1_local;
reg    post_traces_last_spike_time_0_ce1_local;
reg    pre_traces_trace_1_we1_local;
reg    pre_traces_trace_1_ce1_local;
reg    pre_traces_last_spike_time_1_we1_local;
reg    pre_traces_last_spike_time_1_ce1_local;
reg    post_traces_trace_1_we1_local;
reg    post_traces_trace_1_ce1_local;
reg    post_traces_last_spike_time_1_we1_local;
reg    post_traces_last_spike_time_1_ce1_local;
wire   [6:0] lshr_ln1_fu_232_p4;
reg    ap_done_reg;
wire    ap_continue_int;
reg    ap_done_int;
reg   [0:0] ap_NS_fsm;
reg    ap_ST_fsm_state1_blk;
wire    ap_start_int;
wire    ap_ready_sig;
wire    ap_done_sig;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 1'd1;
#0 i_1_fu_60 = 9'd0;
#0 ap_done_reg = 1'b0;
end

snn_top_hls_flow_control_loop_pipe_sequential_init flow_control_loop_pipe_sequential_init_U(
    .ap_clk(ap_clk),
    .ap_rst(ap_rst),
    .ap_start(ap_start),
    .ap_ready(ap_ready_sig),
    .ap_done(ap_done_sig),
    .ap_start_int(ap_start_int),
    .ap_loop_init(ap_loop_init),
    .ap_ready_int(ap_ready_int),
    .ap_loop_exit_ready(ap_condition_exit_pp0_iter0_stage0),
    .ap_loop_exit_done(ap_done_int),
    .ap_continue_int(ap_continue_int),
    .ap_done_int(ap_done_int)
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
        ap_done_reg <= 1'b0;
    end else begin
        if ((ap_continue_int == 1'b1)) begin
            ap_done_reg <= 1'b0;
        end else if (((ap_loop_exit_ready == 1'b1) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
            ap_done_reg <= 1'b1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        if ((icmp_ln730_fu_216_p2 == 1'd0)) begin
            i_1_fu_60 <= add_ln730_fu_222_p2;
        end else if ((ap_loop_init == 1'b1)) begin
            i_1_fu_60 <= 9'd0;
        end
    end
end

always @ (*) begin
    if ((1'b1 == ap_block_state1_pp0_stage0_iter0)) begin
        ap_ST_fsm_state1_blk = 1'b1;
    end else begin
        ap_ST_fsm_state1_blk = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd1) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        ap_condition_exit_pp0_iter0_stage0 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter0_stage0 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_loop_exit_ready == 1'b1) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        ap_done_int = 1'b1;
    end else begin
        ap_done_int = ap_done_reg;
    end
end

always @ (*) begin
    if (((ap_start_int == 1'b0) & (1'b1 == ap_CS_fsm_state1))) begin
        ap_idle = 1'b1;
    end else begin
        ap_idle = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        ap_ready_int = 1'b1;
    end else begin
        ap_ready_int = 1'b0;
    end
end

always @ (*) begin
    if (((1'b1 == ap_CS_fsm_state1) & (ap_loop_init == 1'b1))) begin
        ap_sig_allocacmp_i = 9'd0;
    end else begin
        ap_sig_allocacmp_i = i_1_fu_60;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        post_traces_last_spike_time_0_ce1_local = 1'b1;
    end else begin
        post_traces_last_spike_time_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd0))) begin
        post_traces_last_spike_time_0_we1_local = 1'b1;
    end else begin
        post_traces_last_spike_time_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        post_traces_last_spike_time_1_ce1_local = 1'b1;
    end else begin
        post_traces_last_spike_time_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd1))) begin
        post_traces_last_spike_time_1_we1_local = 1'b1;
    end else begin
        post_traces_last_spike_time_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        post_traces_trace_0_ce1_local = 1'b1;
    end else begin
        post_traces_trace_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd0))) begin
        post_traces_trace_0_we1_local = 1'b1;
    end else begin
        post_traces_trace_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        post_traces_trace_1_ce1_local = 1'b1;
    end else begin
        post_traces_trace_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd1))) begin
        post_traces_trace_1_we1_local = 1'b1;
    end else begin
        post_traces_trace_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        pre_traces_last_spike_time_0_ce1_local = 1'b1;
    end else begin
        pre_traces_last_spike_time_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd0))) begin
        pre_traces_last_spike_time_0_we1_local = 1'b1;
    end else begin
        pre_traces_last_spike_time_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        pre_traces_last_spike_time_1_ce1_local = 1'b1;
    end else begin
        pre_traces_last_spike_time_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd1))) begin
        pre_traces_last_spike_time_1_we1_local = 1'b1;
    end else begin
        pre_traces_last_spike_time_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        pre_traces_trace_0_ce1_local = 1'b1;
    end else begin
        pre_traces_trace_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd0))) begin
        pre_traces_trace_0_we1_local = 1'b1;
    end else begin
        pre_traces_trace_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1))) begin
        pre_traces_trace_1_ce1_local = 1'b1;
    end else begin
        pre_traces_trace_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((icmp_ln730_fu_216_p2 == 1'd0) & (1'b0 == ap_block_state1_pp0_stage0_iter0) & (1'b1 == ap_CS_fsm_state1) & (trunc_ln730_fu_228_p1 == 1'd1))) begin
        pre_traces_trace_1_we1_local = 1'b1;
    end else begin
        pre_traces_trace_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    case (ap_CS_fsm)
        ap_ST_fsm_state1 : begin
            ap_NS_fsm = ap_ST_fsm_state1;
        end
        default : begin
            ap_NS_fsm = 'bx;
        end
    endcase
end

assign add_ln730_fu_222_p2 = (ap_sig_allocacmp_i + 9'd1);

assign ap_CS_fsm_state1 = ap_CS_fsm[32'd0];

always @ (*) begin
    ap_block_state1_pp0_stage0_iter0 = (ap_start_int == 1'b0);
end

assign ap_done = ap_done_sig;

assign ap_loop_exit_ready = ap_condition_exit_pp0_iter0_stage0;

assign ap_ready = ap_ready_sig;

assign icmp_ln730_fu_216_p2 = ((ap_sig_allocacmp_i == 9'd256) ? 1'b1 : 1'b0);

assign lshr_ln1_fu_232_p4 = {{ap_sig_allocacmp_i[7:1]}};

assign post_traces_last_spike_time_0_address1 = zext_ln732_fu_242_p1;

assign post_traces_last_spike_time_0_ce1 = post_traces_last_spike_time_0_ce1_local;

assign post_traces_last_spike_time_0_d1 = 16'd0;

assign post_traces_last_spike_time_0_we1 = post_traces_last_spike_time_0_we1_local;

assign post_traces_last_spike_time_1_address1 = zext_ln732_fu_242_p1;

assign post_traces_last_spike_time_1_ce1 = post_traces_last_spike_time_1_ce1_local;

assign post_traces_last_spike_time_1_d1 = 16'd0;

assign post_traces_last_spike_time_1_we1 = post_traces_last_spike_time_1_we1_local;

assign post_traces_trace_0_address1 = zext_ln732_fu_242_p1;

assign post_traces_trace_0_ce1 = post_traces_trace_0_ce1_local;

assign post_traces_trace_0_d1 = 8'd0;

assign post_traces_trace_0_we1 = post_traces_trace_0_we1_local;

assign post_traces_trace_1_address1 = zext_ln732_fu_242_p1;

assign post_traces_trace_1_ce1 = post_traces_trace_1_ce1_local;

assign post_traces_trace_1_d1 = 8'd0;

assign post_traces_trace_1_we1 = post_traces_trace_1_we1_local;

assign pre_traces_last_spike_time_0_address1 = zext_ln732_fu_242_p1;

assign pre_traces_last_spike_time_0_ce1 = pre_traces_last_spike_time_0_ce1_local;

assign pre_traces_last_spike_time_0_d1 = 16'd0;

assign pre_traces_last_spike_time_0_we1 = pre_traces_last_spike_time_0_we1_local;

assign pre_traces_last_spike_time_1_address1 = zext_ln732_fu_242_p1;

assign pre_traces_last_spike_time_1_ce1 = pre_traces_last_spike_time_1_ce1_local;

assign pre_traces_last_spike_time_1_d1 = 16'd0;

assign pre_traces_last_spike_time_1_we1 = pre_traces_last_spike_time_1_we1_local;

assign pre_traces_trace_0_address1 = zext_ln732_fu_242_p1;

assign pre_traces_trace_0_ce1 = pre_traces_trace_0_ce1_local;

assign pre_traces_trace_0_d1 = 8'd0;

assign pre_traces_trace_0_we1 = pre_traces_trace_0_we1_local;

assign pre_traces_trace_1_address1 = zext_ln732_fu_242_p1;

assign pre_traces_trace_1_ce1 = pre_traces_trace_1_ce1_local;

assign pre_traces_trace_1_d1 = 8'd0;

assign pre_traces_trace_1_we1 = pre_traces_trace_1_we1_local;

assign trunc_ln730_fu_228_p1 = ap_sig_allocacmp_i[0:0];

assign zext_ln732_fu_242_p1 = lshr_ln1_fu_232_p4;

endmodule 
