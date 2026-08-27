





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_decay_eligibility_traces_Pipeline_DECAY_POST (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        p_ZL16post_eligibility_0_address0,
        p_ZL16post_eligibility_0_ce0,
        p_ZL16post_eligibility_0_q0,
        p_ZL16post_eligibility_0_address1,
        p_ZL16post_eligibility_0_ce1,
        p_ZL16post_eligibility_0_we1,
        p_ZL16post_eligibility_0_d1,
        p_ZL16post_eligibility_1_address0,
        p_ZL16post_eligibility_1_ce0,
        p_ZL16post_eligibility_1_q0,
        p_ZL16post_eligibility_1_address1,
        p_ZL16post_eligibility_1_ce1,
        p_ZL16post_eligibility_1_we1,
        p_ZL16post_eligibility_1_d1
);

parameter    ap_ST_fsm_pp0_stage0 = 1'd1;

input   ap_clk;
input   ap_rst;
input   ap_start;
output   ap_done;
output   ap_idle;
output   ap_ready;
output  [6:0] p_ZL16post_eligibility_0_address0;
output   p_ZL16post_eligibility_0_ce0;
input  [7:0] p_ZL16post_eligibility_0_q0;
output  [6:0] p_ZL16post_eligibility_0_address1;
output   p_ZL16post_eligibility_0_ce1;
output   p_ZL16post_eligibility_0_we1;
output  [7:0] p_ZL16post_eligibility_0_d1;
output  [6:0] p_ZL16post_eligibility_1_address0;
output   p_ZL16post_eligibility_1_ce0;
input  [7:0] p_ZL16post_eligibility_1_q0;
output  [6:0] p_ZL16post_eligibility_1_address1;
output   p_ZL16post_eligibility_1_ce1;
output   p_ZL16post_eligibility_1_we1;
output  [7:0] p_ZL16post_eligibility_1_d1;

reg ap_idle;

(* fsm_encoding = "none" *) reg   [0:0] ap_CS_fsm;
wire    ap_CS_fsm_pp0_stage0;
wire    ap_enable_reg_pp0_iter0;
reg    ap_enable_reg_pp0_iter1;
reg    ap_enable_reg_pp0_iter2;
reg    ap_idle_pp0;
wire    ap_block_pp0_stage0_subdone;
wire   [0:0] tmp_fu_96_p3;
reg    ap_condition_exit_pp0_iter0_stage0;
wire    ap_loop_exit_ready;
reg    ap_ready_int;
wire    ap_block_pp0_stage0_11001;
reg   [6:0] p_ZL16post_eligibility_0_addr_reg_182;
reg   [6:0] p_ZL16post_eligibility_0_addr_reg_182_pp0_iter1_reg;
reg   [6:0] p_ZL16post_eligibility_1_addr_reg_188;
reg   [6:0] p_ZL16post_eligibility_1_addr_reg_188_pp0_iter1_reg;
wire   [7:0] sub_ln530_fu_145_p2;
reg   [7:0] sub_ln530_reg_194;
wire   [7:0] sub_ln530_1_fu_165_p2;
reg   [7:0] sub_ln530_1_reg_199;
wire   [63:0] zext_ln525_fu_114_p1;
wire    ap_block_pp0_stage0;
reg   [8:0] j_fu_50;
wire   [8:0] add_ln525_fu_120_p2;
wire    ap_loop_init;
reg   [8:0] ap_sig_allocacmp_j_2;
reg    p_ZL16post_eligibility_0_ce0_local;
reg    p_ZL16post_eligibility_0_we1_local;
reg    p_ZL16post_eligibility_0_ce1_local;
reg    p_ZL16post_eligibility_1_ce0_local;
reg    p_ZL16post_eligibility_1_we1_local;
reg    p_ZL16post_eligibility_1_ce1_local;
wire   [6:0] lshr_ln_fu_104_p4;
wire   [4:0] trunc_ln_fu_131_p4;
wire  signed [7:0] sext_ln530_fu_141_p1;
wire   [4:0] trunc_ln530_1_fu_151_p4;
wire  signed [7:0] sext_ln530_1_fu_161_p1;
reg    ap_done_reg;
wire    ap_continue_int;
reg    ap_done_int;
reg    ap_loop_exit_ready_pp0_iter1_reg;
reg   [0:0] ap_NS_fsm;
wire    ap_enable_pp0;
wire    ap_start_int;
wire    ap_ready_sig;
wire    ap_done_sig;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 1'd1;
#0 ap_enable_reg_pp0_iter1 = 1'b0;
#0 ap_enable_reg_pp0_iter2 = 1'b0;
#0 j_fu_50 = 9'd0;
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
        end else if (((1'b0 == ap_block_pp0_stage0_subdone) & (1'b1 == ap_CS_fsm_pp0_stage0) & (ap_loop_exit_ready_pp0_iter1_reg == 1'b1))) begin
            ap_done_reg <= 1'b1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter1 <= 1'b0;
    end else begin
        if ((1'b1 == ap_condition_exit_pp0_iter0_stage0)) begin
            ap_enable_reg_pp0_iter1 <= 1'b0;
        end else if (((1'b0 == ap_block_pp0_stage0_subdone) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
            ap_enable_reg_pp0_iter1 <= ap_start_int;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter2 <= 1'b0;
    end else begin
        if ((1'b0 == ap_block_pp0_stage0_subdone)) begin
            ap_enable_reg_pp0_iter2 <= ap_enable_reg_pp0_iter1;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        if (((tmp_fu_96_p3 == 1'd0) & (ap_enable_reg_pp0_iter0 == 1'b1))) begin
            j_fu_50 <= add_ln525_fu_120_p2;
        end else if ((ap_loop_init == 1'b1)) begin
            j_fu_50 <= 9'd0;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_loop_exit_ready_pp0_iter1_reg <= ap_loop_exit_ready;
        p_ZL16post_eligibility_0_addr_reg_182 <= zext_ln525_fu_114_p1;
        p_ZL16post_eligibility_0_addr_reg_182_pp0_iter1_reg <= p_ZL16post_eligibility_0_addr_reg_182;
        p_ZL16post_eligibility_1_addr_reg_188 <= zext_ln525_fu_114_p1;
        p_ZL16post_eligibility_1_addr_reg_188_pp0_iter1_reg <= p_ZL16post_eligibility_1_addr_reg_188;
        sub_ln530_1_reg_199 <= sub_ln530_1_fu_165_p2;
        sub_ln530_reg_194 <= sub_ln530_fu_145_p2;
    end
end

always @ (*) begin
    if (((tmp_fu_96_p3 == 1'd1) & (1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_condition_exit_pp0_iter0_stage0 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter0_stage0 = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_subdone) & (1'b1 == ap_CS_fsm_pp0_stage0) & (ap_loop_exit_ready_pp0_iter1_reg == 1'b1))) begin
        ap_done_int = 1'b1;
    end else begin
        ap_done_int = ap_done_reg;
    end
end

always @ (*) begin
    if (((ap_idle_pp0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0) & (ap_start_int == 1'b0))) begin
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
    if (((1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_ready_int = 1'b1;
    end else begin
        ap_ready_int = 1'b0;
    end
end

always @ (*) begin
    if (((ap_loop_init == 1'b1) & (1'b0 == ap_block_pp0_stage0) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_sig_allocacmp_j_2 = 9'd0;
    end else begin
        ap_sig_allocacmp_j_2 = j_fu_50;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL16post_eligibility_0_ce0_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1))) begin
        p_ZL16post_eligibility_0_ce1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1))) begin
        p_ZL16post_eligibility_0_we1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL16post_eligibility_1_ce0_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1))) begin
        p_ZL16post_eligibility_1_ce1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1))) begin
        p_ZL16post_eligibility_1_we1_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_we1_local = 1'b0;
    end
end

always @ (*) begin
    case (ap_CS_fsm)
        ap_ST_fsm_pp0_stage0 : begin
            ap_NS_fsm = ap_ST_fsm_pp0_stage0;
        end
        default : begin
            ap_NS_fsm = 'bx;
        end
    endcase
end

assign add_ln525_fu_120_p2 = (ap_sig_allocacmp_j_2 + 9'd2);

assign ap_CS_fsm_pp0_stage0 = ap_CS_fsm[32'd0];

assign ap_block_pp0_stage0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_11001 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_subdone = ~(1'b1 == 1'b1);

assign ap_done = ap_done_sig;

assign ap_enable_pp0 = (ap_idle_pp0 ^ 1'b1);

assign ap_enable_reg_pp0_iter0 = ap_start_int;

assign ap_loop_exit_ready = ap_condition_exit_pp0_iter0_stage0;

assign ap_ready = ap_ready_sig;

assign lshr_ln_fu_104_p4 = {{ap_sig_allocacmp_j_2[7:1]}};

assign p_ZL16post_eligibility_0_address0 = zext_ln525_fu_114_p1;

assign p_ZL16post_eligibility_0_address1 = p_ZL16post_eligibility_0_addr_reg_182_pp0_iter1_reg;

assign p_ZL16post_eligibility_0_ce0 = p_ZL16post_eligibility_0_ce0_local;

assign p_ZL16post_eligibility_0_ce1 = p_ZL16post_eligibility_0_ce1_local;

assign p_ZL16post_eligibility_0_d1 = sub_ln530_reg_194;

assign p_ZL16post_eligibility_0_we1 = p_ZL16post_eligibility_0_we1_local;

assign p_ZL16post_eligibility_1_address0 = zext_ln525_fu_114_p1;

assign p_ZL16post_eligibility_1_address1 = p_ZL16post_eligibility_1_addr_reg_188_pp0_iter1_reg;

assign p_ZL16post_eligibility_1_ce0 = p_ZL16post_eligibility_1_ce0_local;

assign p_ZL16post_eligibility_1_ce1 = p_ZL16post_eligibility_1_ce1_local;

assign p_ZL16post_eligibility_1_d1 = sub_ln530_1_reg_199;

assign p_ZL16post_eligibility_1_we1 = p_ZL16post_eligibility_1_we1_local;

assign sext_ln530_1_fu_161_p1 = $signed(trunc_ln530_1_fu_151_p4);

assign sext_ln530_fu_141_p1 = $signed(trunc_ln_fu_131_p4);

assign sub_ln530_1_fu_165_p2 = ($signed(p_ZL16post_eligibility_1_q0) - $signed(sext_ln530_1_fu_161_p1));

assign sub_ln530_fu_145_p2 = ($signed(p_ZL16post_eligibility_0_q0) - $signed(sext_ln530_fu_141_p1));

assign tmp_fu_96_p3 = ap_sig_allocacmp_j_2[32'd8];

assign trunc_ln530_1_fu_151_p4 = {{p_ZL16post_eligibility_1_q0[7:3]}};

assign trunc_ln_fu_131_p4 = {{p_ZL16post_eligibility_0_q0[7:3]}};

assign zext_ln525_fu_114_p1 = lshr_ln_fu_104_p4;

endmodule 
