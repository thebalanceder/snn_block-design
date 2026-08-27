





`timescale 1 ns / 1 ps 

(* DowngradeIPIdentifiedWarnings="yes" *)
module snn_top_hls_apply_rstdp_reward_Pipeline_RSTDP_INNER (
        ap_clk,
        ap_rst,
        ap_start,
        ap_done,
        ap_idle,
        ap_ready,
        i,
        sext_ln486,
        shift_sel,
        empty,
        p_ZL16post_eligibility_0_address0,
        p_ZL16post_eligibility_0_ce0,
        p_ZL16post_eligibility_0_q0,
        p_ZL16post_eligibility_1_address0,
        p_ZL16post_eligibility_1_ce0,
        p_ZL16post_eligibility_1_q0,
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

parameter    ap_ST_fsm_pp0_stage0 = 1'd1;

input   ap_clk;
input   ap_rst;
input   ap_start;
output   ap_done;
output   ap_idle;
output   ap_ready;
input  [7:0] i;
input  [7:0] sext_ln486;
input  [1:0] shift_sel;
input  [0:0] empty;
output  [6:0] p_ZL16post_eligibility_0_address0;
output   p_ZL16post_eligibility_0_ce0;
input  [7:0] p_ZL16post_eligibility_0_q0;
output  [6:0] p_ZL16post_eligibility_1_address0;
output   p_ZL16post_eligibility_1_ce0;
input  [7:0] p_ZL16post_eligibility_1_q0;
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

(* fsm_encoding = "none" *) reg   [0:0] ap_CS_fsm;
wire    ap_CS_fsm_pp0_stage0;
wire    ap_enable_reg_pp0_iter0;
reg    ap_enable_reg_pp0_iter1;
reg    ap_enable_reg_pp0_iter2;
reg    ap_enable_reg_pp0_iter3;
reg    ap_enable_reg_pp0_iter4;
reg    ap_idle_pp0;
wire    ap_block_pp0_stage0_subdone;
wire   [0:0] icmp_ln479_fu_214_p2;
reg    ap_condition_exit_pp0_iter0_stage0;
wire    ap_loop_exit_ready;
reg    ap_ready_int;
wire    ap_block_pp0_stage0_11001;
wire  signed [15:0] sext_ln486_cast_fu_202_p1;
reg  signed [15:0] sext_ln486_cast_reg_495;
wire   [0:0] trunc_ln479_fu_226_p1;
reg   [0:0] trunc_ln479_reg_504;
reg   [0:0] trunc_ln479_reg_504_pp0_iter1_reg;
reg   [0:0] trunc_ln479_reg_504_pp0_iter2_reg;
reg   [0:0] trunc_ln479_reg_504_pp0_iter3_reg;
wire   [6:0] lshr_ln_fu_230_p4;
reg   [6:0] lshr_ln_reg_510;
reg   [6:0] lshr_ln_reg_510_pp0_iter1_reg;
wire  signed [7:0] post_elig_fu_251_p3;
reg  signed [7:0] post_elig_reg_525;
wire   [0:0] icmp_ln483_fu_258_p2;
reg   [0:0] icmp_ln483_reg_530;
reg   [0:0] icmp_ln483_reg_530_pp0_iter2_reg;
reg   [0:0] icmp_ln483_reg_530_pp0_iter3_reg;
reg   [14:0] p_ZL13weight_memory_0_addr_reg_534;
reg   [14:0] p_ZL13weight_memory_0_addr_reg_534_pp0_iter3_reg;
reg   [14:0] p_ZL13weight_memory_1_addr_reg_540;
reg   [14:0] p_ZL13weight_memory_1_addr_reg_540_pp0_iter3_reg;
wire   [6:0] scaled_4_fu_361_p11;
reg   [6:0] scaled_4_reg_546;
wire   [7:0] add_ln502_fu_416_p2;
reg   [7:0] add_ln502_reg_551;
wire   [8:0] w_fu_422_p2;
reg   [8:0] w_reg_556;
reg   [1:0] tmp_64_reg_561;
wire   [63:0] zext_ln479_fu_240_p1;
wire    ap_block_pp0_stage0;
wire   [63:0] zext_ln501_fu_270_p1;
reg   [8:0] j_fu_114;
wire   [8:0] add_ln479_fu_220_p2;
wire    ap_loop_init;
reg   [8:0] ap_sig_allocacmp_j_3;
reg    p_ZL16post_eligibility_0_ce0_local;
reg    p_ZL16post_eligibility_1_ce0_local;
reg    p_ZL13weight_memory_0_ce0_local;
reg    p_ZL13weight_memory_0_we1_local;
wire   [7:0] select_ln335_fu_462_p3;
reg    p_ZL13weight_memory_0_ce1_local;
reg    p_ZL13weight_memory_1_ce0_local;
reg    p_ZL13weight_memory_1_we1_local;
reg    p_ZL13weight_memory_1_ce1_local;
wire   [14:0] tmp_s_fu_264_p3;
wire  signed [7:0] mul_ln486_fu_279_p1;
wire   [15:0] mul_ln486_fu_279_p2;
wire   [3:0] scaled_fu_284_p4;
wire   [5:0] scaled_2_fu_308_p4;
wire   [4:0] scaled_3_fu_322_p4;
wire   [0:0] icmp_ln490_fu_336_p2;
wire   [0:0] icmp_ln490_1_fu_341_p2;
wire   [0:0] icmp_ln490_2_fu_346_p2;
wire  signed [6:0] scaled_4_fu_361_p2;
wire  signed [6:0] scaled_4_fu_361_p4;
wire   [6:0] scaled_4_fu_361_p6;
wire  signed [6:0] scaled_4_fu_361_p8;
wire   [6:0] scaled_4_fu_361_p9;
wire   [2:0] scaled_4_fu_361_p10;
wire  signed [7:0] sext_ln489_3_fu_385_p1;
wire   [7:0] delta_fu_388_p2;
wire  signed [7:0] delta_1_fu_394_p3;
wire  signed [7:0] current_w_fu_405_p3;
wire  signed [8:0] sext_ln498_fu_401_p1;
wire  signed [8:0] sext_ln502_fu_412_p1;
wire   [0:0] icmp_ln335_fu_438_p2;
wire   [0:0] icmp_ln336_fu_443_p2;
wire   [0:0] or_ln335_fu_456_p2;
wire   [7:0] select_ln335_3_fu_448_p3;
reg    ap_done_reg;
wire    ap_continue_int;
reg    ap_done_int;
reg    ap_loop_exit_ready_pp0_iter1_reg;
reg    ap_loop_exit_ready_pp0_iter2_reg;
reg    ap_loop_exit_ready_pp0_iter3_reg;
reg   [0:0] ap_NS_fsm;
wire    ap_enable_pp0;
wire    ap_start_int;
wire    ap_ready_sig;
wire    ap_done_sig;
wire  signed [2:0] scaled_4_fu_361_p1;
wire   [2:0] scaled_4_fu_361_p3;
wire   [2:0] scaled_4_fu_361_p5;
wire   [2:0] scaled_4_fu_361_p7;
wire    ap_ce_reg;


initial begin
#0 ap_CS_fsm = 1'd1;
#0 ap_enable_reg_pp0_iter1 = 1'b0;
#0 ap_enable_reg_pp0_iter2 = 1'b0;
#0 ap_enable_reg_pp0_iter3 = 1'b0;
#0 ap_enable_reg_pp0_iter4 = 1'b0;
#0 j_fu_114 = 9'd0;
#0 ap_done_reg = 1'b0;
end

snn_top_hls_mul_8s_8s_16_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .din0_WIDTH( 8 ),
    .din1_WIDTH( 8 ),
    .dout_WIDTH( 16 ))
mul_8s_8s_16_1_1_U143(
    .din0(post_elig_reg_525),
    .din1(mul_ln486_fu_279_p1),
    .dout(mul_ln486_fu_279_p2)
);

(* dissolve_hierarchy = "yes" *) snn_top_hls_sparsemux_9_3_7_1_1 #(
    .ID( 1 ),
    .NUM_STAGE( 1 ),
    .CASE0( 3'h4 ),
    .din0_WIDTH( 7 ),
    .CASE1( 3'h2 ),
    .din1_WIDTH( 7 ),
    .CASE2( 3'h1 ),
    .din2_WIDTH( 7 ),
    .CASE3( 3'h0 ),
    .din3_WIDTH( 7 ),
    .def_WIDTH( 7 ),
    .sel_WIDTH( 3 ),
    .dout_WIDTH( 7 ))
sparsemux_9_3_7_1_1_U144(
    .din0(scaled_4_fu_361_p2),
    .din1(scaled_4_fu_361_p4),
    .din2(scaled_4_fu_361_p6),
    .din3(scaled_4_fu_361_p8),
    .def(scaled_4_fu_361_p9),
    .sel(scaled_4_fu_361_p10),
    .dout(scaled_4_fu_361_p11)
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
        end else if (((ap_loop_exit_ready_pp0_iter3_reg == 1'b1) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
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
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter3 <= 1'b0;
    end else begin
        if ((1'b0 == ap_block_pp0_stage0_subdone)) begin
            ap_enable_reg_pp0_iter3 <= ap_enable_reg_pp0_iter2;
        end
    end
end

always @ (posedge ap_clk) begin
    if (ap_rst == 1'b1) begin
        ap_enable_reg_pp0_iter4 <= 1'b0;
    end else begin
        if ((1'b0 == ap_block_pp0_stage0_subdone)) begin
            ap_enable_reg_pp0_iter4 <= ap_enable_reg_pp0_iter3;
        end
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        if (((icmp_ln479_fu_214_p2 == 1'd0) & (ap_enable_reg_pp0_iter0 == 1'b1))) begin
            j_fu_114 <= add_ln479_fu_220_p2;
        end else if ((ap_loop_init == 1'b1)) begin
            j_fu_114 <= 9'd0;
        end
    end
end

always @ (posedge ap_clk) begin
    if ((1'b0 == ap_block_pp0_stage0_11001)) begin
        add_ln502_reg_551 <= add_ln502_fu_416_p2;
        ap_loop_exit_ready_pp0_iter3_reg <= ap_loop_exit_ready_pp0_iter2_reg;
        icmp_ln483_reg_530_pp0_iter2_reg <= icmp_ln483_reg_530;
        icmp_ln483_reg_530_pp0_iter3_reg <= icmp_ln483_reg_530_pp0_iter2_reg;
        p_ZL13weight_memory_0_addr_reg_534 <= zext_ln501_fu_270_p1;
        p_ZL13weight_memory_0_addr_reg_534_pp0_iter3_reg <= p_ZL13weight_memory_0_addr_reg_534;
        p_ZL13weight_memory_1_addr_reg_540 <= zext_ln501_fu_270_p1;
        p_ZL13weight_memory_1_addr_reg_540_pp0_iter3_reg <= p_ZL13weight_memory_1_addr_reg_540;
        scaled_4_reg_546 <= scaled_4_fu_361_p11;
        tmp_64_reg_561 <= {{w_fu_422_p2[8:7]}};
        trunc_ln479_reg_504_pp0_iter2_reg <= trunc_ln479_reg_504_pp0_iter1_reg;
        trunc_ln479_reg_504_pp0_iter3_reg <= trunc_ln479_reg_504_pp0_iter2_reg;
        w_reg_556 <= w_fu_422_p2;
    end
end

always @ (posedge ap_clk) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_loop_exit_ready_pp0_iter1_reg <= ap_loop_exit_ready;
        ap_loop_exit_ready_pp0_iter2_reg <= ap_loop_exit_ready_pp0_iter1_reg;
        icmp_ln483_reg_530 <= icmp_ln483_fu_258_p2;
        lshr_ln_reg_510 <= {{ap_sig_allocacmp_j_3[7:1]}};
        lshr_ln_reg_510_pp0_iter1_reg <= lshr_ln_reg_510;
        post_elig_reg_525 <= post_elig_fu_251_p3;
        sext_ln486_cast_reg_495 <= sext_ln486_cast_fu_202_p1;
        trunc_ln479_reg_504 <= trunc_ln479_fu_226_p1;
        trunc_ln479_reg_504_pp0_iter1_reg <= trunc_ln479_reg_504;
    end
end

always @ (*) begin
    if (((icmp_ln479_fu_214_p2 == 1'd1) & (1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_condition_exit_pp0_iter0_stage0 = 1'b1;
    end else begin
        ap_condition_exit_pp0_iter0_stage0 = 1'b0;
    end
end

always @ (*) begin
    if (((ap_loop_exit_ready_pp0_iter3_reg == 1'b1) & (1'b0 == ap_block_pp0_stage0_subdone))) begin
        ap_done_int = 1'b1;
    end else begin
        ap_done_int = ap_done_reg;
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
    if (((1'b0 == ap_block_pp0_stage0_subdone) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        ap_ready_int = 1'b1;
    end else begin
        ap_ready_int = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0) & (1'b1 == ap_CS_fsm_pp0_stage0) & (ap_loop_init == 1'b1))) begin
        ap_sig_allocacmp_j_3 = 9'd0;
    end else begin
        ap_sig_allocacmp_j_3 = j_fu_114;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1))) begin
        p_ZL13weight_memory_0_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1))) begin
        p_ZL13weight_memory_0_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (icmp_ln483_reg_530_pp0_iter3_reg == 1'd0) & (trunc_ln479_reg_504_pp0_iter3_reg == 1'd0))) begin
        p_ZL13weight_memory_0_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_0_we1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter2 == 1'b1))) begin
        p_ZL13weight_memory_1_ce0_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce0_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1))) begin
        p_ZL13weight_memory_1_ce1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_ce1_local = 1'b0;
    end
end

always @ (*) begin
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter4 == 1'b1) & (icmp_ln483_reg_530_pp0_iter3_reg == 1'd0) & (trunc_ln479_reg_504_pp0_iter3_reg == 1'd1))) begin
        p_ZL13weight_memory_1_we1_local = 1'b1;
    end else begin
        p_ZL13weight_memory_1_we1_local = 1'b0;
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
    if (((1'b0 == ap_block_pp0_stage0_11001) & (ap_enable_reg_pp0_iter0 == 1'b1) & (1'b1 == ap_CS_fsm_pp0_stage0))) begin
        p_ZL16post_eligibility_1_ce0_local = 1'b1;
    end else begin
        p_ZL16post_eligibility_1_ce0_local = 1'b0;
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

assign add_ln479_fu_220_p2 = (ap_sig_allocacmp_j_3 + 9'd1);

assign add_ln502_fu_416_p2 = ($signed(delta_1_fu_394_p3) + $signed(current_w_fu_405_p3));

assign ap_CS_fsm_pp0_stage0 = ap_CS_fsm[32'd0];

assign ap_block_pp0_stage0 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_11001 = ~(1'b1 == 1'b1);

assign ap_block_pp0_stage0_subdone = ~(1'b1 == 1'b1);

assign ap_done = ap_done_sig;

assign ap_enable_pp0 = (ap_idle_pp0 ^ 1'b1);

assign ap_enable_reg_pp0_iter0 = ap_start_int;

assign ap_loop_exit_ready = ap_condition_exit_pp0_iter0_stage0;

assign ap_ready = ap_ready_sig;

assign current_w_fu_405_p3 = ((trunc_ln479_reg_504_pp0_iter2_reg[0:0] == 1'b1) ? p_ZL13weight_memory_1_q0 : p_ZL13weight_memory_0_q0);

assign delta_1_fu_394_p3 = ((empty[0:0] == 1'b1) ? delta_fu_388_p2 : sext_ln489_3_fu_385_p1);

assign delta_fu_388_p2 = ($signed(8'd0) - $signed(sext_ln489_3_fu_385_p1));

assign icmp_ln335_fu_438_p2 = ((tmp_64_reg_561 == 2'd1) ? 1'b1 : 1'b0);

assign icmp_ln336_fu_443_p2 = (($signed(w_reg_556) < $signed(9'd384)) ? 1'b1 : 1'b0);

assign icmp_ln479_fu_214_p2 = ((ap_sig_allocacmp_j_3 == 9'd256) ? 1'b1 : 1'b0);

assign icmp_ln483_fu_258_p2 = ((post_elig_fu_251_p3 == 8'd0) ? 1'b1 : 1'b0);

assign icmp_ln490_1_fu_341_p2 = ((shift_sel == 2'd1) ? 1'b1 : 1'b0);

assign icmp_ln490_2_fu_346_p2 = ((shift_sel == 2'd0) ? 1'b1 : 1'b0);

assign icmp_ln490_fu_336_p2 = ((shift_sel == 2'd2) ? 1'b1 : 1'b0);

assign lshr_ln_fu_230_p4 = {{ap_sig_allocacmp_j_3[7:1]}};

assign mul_ln486_fu_279_p1 = sext_ln486_cast_reg_495;

assign or_ln335_fu_456_p2 = (icmp_ln336_fu_443_p2 | icmp_ln335_fu_438_p2);

assign p_ZL13weight_memory_0_address0 = zext_ln501_fu_270_p1;

assign p_ZL13weight_memory_0_address1 = p_ZL13weight_memory_0_addr_reg_534_pp0_iter3_reg;

assign p_ZL13weight_memory_0_ce0 = p_ZL13weight_memory_0_ce0_local;

assign p_ZL13weight_memory_0_ce1 = p_ZL13weight_memory_0_ce1_local;

assign p_ZL13weight_memory_0_d1 = select_ln335_fu_462_p3;

assign p_ZL13weight_memory_0_we1 = p_ZL13weight_memory_0_we1_local;

assign p_ZL13weight_memory_1_address0 = zext_ln501_fu_270_p1;

assign p_ZL13weight_memory_1_address1 = p_ZL13weight_memory_1_addr_reg_540_pp0_iter3_reg;

assign p_ZL13weight_memory_1_ce0 = p_ZL13weight_memory_1_ce0_local;

assign p_ZL13weight_memory_1_ce1 = p_ZL13weight_memory_1_ce1_local;

assign p_ZL13weight_memory_1_d1 = select_ln335_fu_462_p3;

assign p_ZL13weight_memory_1_we1 = p_ZL13weight_memory_1_we1_local;

assign p_ZL16post_eligibility_0_address0 = zext_ln479_fu_240_p1;

assign p_ZL16post_eligibility_0_ce0 = p_ZL16post_eligibility_0_ce0_local;

assign p_ZL16post_eligibility_1_address0 = zext_ln479_fu_240_p1;

assign p_ZL16post_eligibility_1_ce0 = p_ZL16post_eligibility_1_ce0_local;

assign post_elig_fu_251_p3 = ((trunc_ln479_reg_504[0:0] == 1'b1) ? p_ZL16post_eligibility_1_q0 : p_ZL16post_eligibility_0_q0);

assign scaled_2_fu_308_p4 = {{mul_ln486_fu_279_p2[15:10]}};

assign scaled_3_fu_322_p4 = {{mul_ln486_fu_279_p2[15:11]}};

assign scaled_4_fu_361_p10 = {{{icmp_ln490_fu_336_p2}, {icmp_ln490_1_fu_341_p2}}, {icmp_ln490_2_fu_346_p2}};

assign scaled_4_fu_361_p2 = $signed(scaled_3_fu_322_p4);

assign scaled_4_fu_361_p4 = $signed(scaled_2_fu_308_p4);

assign scaled_4_fu_361_p6 = {{mul_ln486_fu_279_p2[15:9]}};

assign scaled_4_fu_361_p8 = $signed(scaled_fu_284_p4);

assign scaled_4_fu_361_p9 = 'bx;

assign scaled_fu_284_p4 = {{mul_ln486_fu_279_p2[15:12]}};

assign select_ln335_3_fu_448_p3 = ((icmp_ln335_fu_438_p2[0:0] == 1'b1) ? 8'd127 : 8'd128);

assign select_ln335_fu_462_p3 = ((or_ln335_fu_456_p2[0:0] == 1'b1) ? select_ln335_3_fu_448_p3 : add_ln502_reg_551);

assign sext_ln486_cast_fu_202_p1 = $signed(sext_ln486);

assign sext_ln489_3_fu_385_p1 = $signed(scaled_4_reg_546);

assign sext_ln498_fu_401_p1 = delta_1_fu_394_p3;

assign sext_ln502_fu_412_p1 = current_w_fu_405_p3;

assign tmp_s_fu_264_p3 = {{i}, {lshr_ln_reg_510_pp0_iter1_reg}};

assign trunc_ln479_fu_226_p1 = ap_sig_allocacmp_j_3[0:0];

assign w_fu_422_p2 = ($signed(sext_ln498_fu_401_p1) + $signed(sext_ln502_fu_412_p1));

assign zext_ln479_fu_240_p1 = lshr_ln_fu_230_p4;

assign zext_ln501_fu_270_p1 = tmp_s_fu_264_p3;

endmodule 
