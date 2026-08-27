













`timescale 1ns / 1ps

module snn_boardless_hls_rtl_sim_top #(
    parameter NUM_NEURONS           = 1024,
    parameter NUM_AXONS             = 1024,
    parameter NUM_PARALLEL_UNITS    = 4,
    parameter SPIKE_BUFFER_DEPTH    = 64,
    parameter HLS_NEURON_ID_WIDTH   = 10,
    parameter NEURON_ID_WIDTH       = 10,
    parameter WEIGHT_WIDTH          = 8,
    parameter DATA_WIDTH            = 16,
    parameter THRESHOLD_WIDTH       = 16,
    parameter LEAK_WIDTH            = 8,
    parameter REFRAC_WIDTH          = 8,
    parameter ROUTER_BUFFER_DEPTH   = 512
)(
    input  wire         clk,
    input  wire         rst_n,

    
    input  wire         s_axi_ctrl_AWVALID,
    output wire         s_axi_ctrl_AWREADY,
    input  wire [7:0]   s_axi_ctrl_AWADDR,
    input  wire         s_axi_ctrl_WVALID,
    output wire         s_axi_ctrl_WREADY,
    input  wire [31:0]  s_axi_ctrl_WDATA,
    input  wire [3:0]   s_axi_ctrl_WSTRB,
    input  wire         s_axi_ctrl_ARVALID,
    output wire         s_axi_ctrl_ARREADY,
    input  wire [7:0]   s_axi_ctrl_ARADDR,
    output wire         s_axi_ctrl_RVALID,
    input  wire         s_axi_ctrl_RREADY,
    output wire [31:0]  s_axi_ctrl_RDATA,
    output wire [1:0]   s_axi_ctrl_RRESP,
    output wire         s_axi_ctrl_BVALID,
    input  wire         s_axi_ctrl_BREADY,
    output wire [1:0]   s_axi_ctrl_BRESP,
    output wire         interrupt,

    
    input  wire [31:0]  s_axis_spikes_TDATA,
    input  wire         s_axis_spikes_TVALID,
    output wire         s_axis_spikes_TREADY,
    input  wire [3:0]   s_axis_spikes_TKEEP,
    input  wire [3:0]   s_axis_spikes_TSTRB,
    input  wire [0:0]   s_axis_spikes_TUSER,
    input  wire [0:0]   s_axis_spikes_TLAST,
    input  wire [0:0]   s_axis_spikes_TID,
    input  wire [0:0]   s_axis_spikes_TDEST,

    
    input  wire [31:0]  s_axis_weights_TDATA,
    input  wire         s_axis_weights_TVALID,
    output wire         s_axis_weights_TREADY,
    input  wire [3:0]   s_axis_weights_TKEEP,
    input  wire [3:0]   s_axis_weights_TSTRB,
    input  wire [0:0]   s_axis_weights_TUSER,
    input  wire [0:0]   s_axis_weights_TLAST,
    input  wire [0:0]   s_axis_weights_TID,
    input  wire [0:0]   s_axis_weights_TDEST,

    
    output wire [31:0]  m_axis_spikes_TDATA,
    output wire         m_axis_spikes_TVALID,
    input  wire         m_axis_spikes_TREADY,
    output wire [3:0]   m_axis_spikes_TKEEP,
    output wire [3:0]   m_axis_spikes_TSTRB,
    output wire [0:0]   m_axis_spikes_TUSER,
    output wire [0:0]   m_axis_spikes_TLAST,
    output wire [0:0]   m_axis_spikes_TID,
    output wire [0:0]   m_axis_spikes_TDEST,

    
    output wire [31:0]  m_axis_weights_TDATA,
    output wire         m_axis_weights_TVALID,
    input  wire         m_axis_weights_TREADY,
    output wire [3:0]   m_axis_weights_TKEEP,
    output wire [3:0]   m_axis_weights_TSTRB,
    output wire [0:0]   m_axis_weights_TUSER,
    output wire [0:0]   m_axis_weights_TLAST,
    output wire [0:0]   m_axis_weights_TID,
    output wire [0:0]   m_axis_weights_TDEST,

    
    input  wire         router_config_we,
    input  wire [31:0]  router_config_addr,
    input  wire [31:0]  router_config_data,
    output wire [31:0]  router_config_rdata,

    
    output wire [31:0]  routed_spike_count,
    output wire [31:0]  neuron_spike_count,
    output wire         router_busy,
    output wire         neuron_array_busy,
    output wire         snn_ready,
    output wire         snn_busy,
    output wire         hls_snn_enable,
    output wire         hls_snn_reset,
    output wire [15:0]  hls_threshold,
    output wire [15:0]  hls_leak_rate,
    output wire         hls_to_rtl_spike_event,
    output wire [HLS_NEURON_ID_WIDTH-1:0] hls_to_rtl_spike_id,
    output wire         rtl_to_hls_spike_valid,
    output wire [HLS_NEURON_ID_WIDTH-1:0] rtl_to_hls_spike_id
);

    
    
    
    wire [0:0] hls_spike_in_valid;
    wire [HLS_NEURON_ID_WIDTH-1:0] hls_spike_in_neuron_id;
    wire [WEIGHT_WIDTH-1:0] hls_spike_in_weight;
    wire [0:0] hls_spike_in_ready;

    wire [0:0] hls_spike_out_valid;
    wire [HLS_NEURON_ID_WIDTH-1:0] hls_spike_out_neuron_id;
    wire [WEIGHT_WIDTH-1:0] hls_spike_out_weight;
    wire [0:0] hls_spike_out_ready;

    wire [0:0] hls_enable;
    wire [0:0] hls_reset;
    wire [THRESHOLD_WIDTH-1:0] threshold_out;
    wire [15:0] leak_rate_out;

    
    
    wire [31:0] s_axis_data_TDATA = 32'd0;
    wire        s_axis_data_TVALID = 1'b0;
    wire        s_axis_data_TREADY;
    wire [3:0]  s_axis_data_TKEEP = 4'd0;
    wire [3:0]  s_axis_data_TSTRB = 4'd0;
    wire [0:0]  s_axis_data_TUSER = 1'b0;
    wire [0:0]  s_axis_data_TLAST = 1'b0;
    wire [0:0]  s_axis_data_TID = 1'b0;
    wire [0:0]  s_axis_data_TDEST = 1'b0;

    
    
    
    snn_top_hls u_hls (
        .ap_clk                 (clk),
        .ap_rst_n               (rst_n),
        .s_axis_spikes_TDATA    (s_axis_spikes_TDATA),
        .s_axis_spikes_TVALID   (s_axis_spikes_TVALID),
        .s_axis_spikes_TREADY   (s_axis_spikes_TREADY),
        .s_axis_spikes_TKEEP    (s_axis_spikes_TKEEP),
        .s_axis_spikes_TSTRB    (s_axis_spikes_TSTRB),
        .s_axis_spikes_TUSER    (s_axis_spikes_TUSER),
        .s_axis_spikes_TLAST    (s_axis_spikes_TLAST),
        .s_axis_spikes_TID      (s_axis_spikes_TID),
        .s_axis_spikes_TDEST    (s_axis_spikes_TDEST),
        .s_axis_data_TDATA      (s_axis_data_TDATA),
        .s_axis_data_TVALID     (s_axis_data_TVALID),
        .s_axis_data_TREADY     (s_axis_data_TREADY),
        .s_axis_data_TKEEP      (s_axis_data_TKEEP),
        .s_axis_data_TSTRB      (s_axis_data_TSTRB),
        .s_axis_data_TUSER      (s_axis_data_TUSER),
        .s_axis_data_TLAST      (s_axis_data_TLAST),
        .s_axis_data_TID        (s_axis_data_TID),
        .s_axis_data_TDEST      (s_axis_data_TDEST),
        .s_axis_weights_TDATA   (s_axis_weights_TDATA),
        .s_axis_weights_TVALID  (s_axis_weights_TVALID),
        .s_axis_weights_TREADY  (s_axis_weights_TREADY),
        .s_axis_weights_TKEEP   (s_axis_weights_TKEEP),
        .s_axis_weights_TSTRB   (s_axis_weights_TSTRB),
        .s_axis_weights_TUSER   (s_axis_weights_TUSER),
        .s_axis_weights_TLAST   (s_axis_weights_TLAST),
        .s_axis_weights_TID     (s_axis_weights_TID),
        .s_axis_weights_TDEST   (s_axis_weights_TDEST),
        .m_axis_spikes_TDATA    (m_axis_spikes_TDATA),
        .m_axis_spikes_TVALID   (m_axis_spikes_TVALID),
        .m_axis_spikes_TREADY   (m_axis_spikes_TREADY),
        .m_axis_spikes_TKEEP    (m_axis_spikes_TKEEP),
        .m_axis_spikes_TSTRB    (m_axis_spikes_TSTRB),
        .m_axis_spikes_TUSER    (m_axis_spikes_TUSER),
        .m_axis_spikes_TLAST    (m_axis_spikes_TLAST),
        .m_axis_spikes_TID      (m_axis_spikes_TID),
        .m_axis_spikes_TDEST    (m_axis_spikes_TDEST),
        .m_axis_weights_TDATA   (m_axis_weights_TDATA),
        .m_axis_weights_TVALID  (m_axis_weights_TVALID),
        .m_axis_weights_TREADY  (m_axis_weights_TREADY),
        .m_axis_weights_TKEEP   (m_axis_weights_TKEEP),
        .m_axis_weights_TSTRB   (m_axis_weights_TSTRB),
        .m_axis_weights_TUSER   (m_axis_weights_TUSER),
        .m_axis_weights_TLAST   (m_axis_weights_TLAST),
        .m_axis_weights_TID     (m_axis_weights_TID),
        .m_axis_weights_TDEST   (m_axis_weights_TDEST),
        .spike_in_valid         (hls_spike_in_valid),
        .spike_in_neuron_id     (hls_spike_in_neuron_id),
        .spike_in_weight        (hls_spike_in_weight),
        .spike_in_ready         (hls_spike_in_ready),
        .spike_out_valid        (hls_spike_out_valid),
        .spike_out_neuron_id    (hls_spike_out_neuron_id),
        .spike_out_weight       (hls_spike_out_weight),
        .spike_out_ready        (hls_spike_out_ready),
        .snn_enable             (hls_enable),
        .snn_reset              (hls_reset),
        .threshold_out          (threshold_out),
        .leak_rate_out          (leak_rate_out),
        .snn_ready              (snn_ready),
        .snn_busy               (snn_busy),
        .s_axi_ctrl_AWVALID     (s_axi_ctrl_AWVALID),
        .s_axi_ctrl_AWREADY     (s_axi_ctrl_AWREADY),
        .s_axi_ctrl_AWADDR      (s_axi_ctrl_AWADDR),
        .s_axi_ctrl_WVALID      (s_axi_ctrl_WVALID),
        .s_axi_ctrl_WREADY      (s_axi_ctrl_WREADY),
        .s_axi_ctrl_WDATA       (s_axi_ctrl_WDATA),
        .s_axi_ctrl_WSTRB       (s_axi_ctrl_WSTRB),
        .s_axi_ctrl_ARVALID     (s_axi_ctrl_ARVALID),
        .s_axi_ctrl_ARREADY     (s_axi_ctrl_ARREADY),
        .s_axi_ctrl_ARADDR      (s_axi_ctrl_ARADDR),
        .s_axi_ctrl_RVALID      (s_axi_ctrl_RVALID),
        .s_axi_ctrl_RREADY      (s_axi_ctrl_RREADY),
        .s_axi_ctrl_RDATA       (s_axi_ctrl_RDATA),
        .s_axi_ctrl_RRESP       (s_axi_ctrl_RRESP),
        .s_axi_ctrl_BVALID      (s_axi_ctrl_BVALID),
        .s_axi_ctrl_BREADY      (s_axi_ctrl_BREADY),
        .s_axi_ctrl_BRESP       (s_axi_ctrl_BRESP),
        .interrupt              (interrupt)
    );

    
    
    
    reg hls_spike_valid_d;
    reg [HLS_NEURON_ID_WIDTH-1:0] hls_spike_nid_d;
    reg [WEIGHT_WIDTH-1:0] hls_spike_wt_d;

    wire hls_spike_payload_changed =
        (hls_spike_in_neuron_id != hls_spike_nid_d) ||
        (hls_spike_in_weight    != hls_spike_wt_d);

    assign hls_to_rtl_spike_event = hls_spike_in_valid[0] &
                                    (~hls_spike_valid_d | hls_spike_payload_changed);
    assign hls_to_rtl_spike_id = hls_spike_in_neuron_id;

    always @(posedge clk) begin
        if (!rst_n || hls_reset[0] || !hls_enable[0]) begin
            hls_spike_valid_d <= 1'b0;
            hls_spike_nid_d   <= {HLS_NEURON_ID_WIDTH{1'b0}};
            hls_spike_wt_d    <= {WEIGHT_WIDTH{1'b0}};
        end else begin
            hls_spike_valid_d <= hls_spike_in_valid[0];
            if (hls_spike_in_valid[0]) begin
                hls_spike_nid_d <= hls_spike_in_neuron_id;
                hls_spike_wt_d  <= hls_spike_in_weight;
            end
        end
    end

    
    
    
    wire router_input_valid;
    wire [NEURON_ID_WIDTH-1:0] router_input_neuron_id;
    wire router_input_ready;
    wire [NEURON_ID_WIDTH-1:0] hls_spike_in_neuron_id_rtl =
        {{(NEURON_ID_WIDTH-HLS_NEURON_ID_WIDTH){1'b0}}, hls_spike_in_neuron_id};

    wire router_spike_valid;
    wire [NEURON_ID_WIDTH-1:0] router_spike_dest_id;
    wire [WEIGHT_WIDTH-1:0] router_spike_weight;
    wire router_spike_exc_inh;
    wire router_spike_ready;
    wire fifo_overflow_unused;

    wire neuron_spike_valid;
    wire [NEURON_ID_WIDTH-1:0] neuron_spike_id;
    wire neuron_spike_ready_wire;
    wire [31:0] neuron_throughput_counter_unused;
    wire [7:0] active_neurons_unused;

    assign router_input_valid =
        (hls_to_rtl_spike_event && (hls_spike_in_neuron_id_rtl < NUM_NEURONS)) |
        neuron_spike_valid;
    assign router_input_neuron_id =
        (hls_to_rtl_spike_event && (hls_spike_in_neuron_id_rtl < NUM_NEURONS))
        ? hls_spike_in_neuron_id_rtl
        : neuron_spike_id;
    assign hls_spike_in_ready = router_input_ready;
    assign neuron_spike_ready_wire = router_input_ready & ~hls_to_rtl_spike_event;

    spike_router #(
        .NUM_NEURONS     (NUM_NEURONS),
        .MAX_FANOUT      (32),
        .WEIGHT_WIDTH    (WEIGHT_WIDTH),
        .NEURON_ID_WIDTH (NEURON_ID_WIDTH),
        .DELAY_WIDTH     (8),
        .FIFO_DEPTH      (ROUTER_BUFFER_DEPTH)
    ) u_spike_router (
        .clk               (clk),
        .rst_n             (rst_n & ~hls_reset[0]),
        .s_spike_valid     (router_input_valid),
        .s_spike_neuron_id (router_input_neuron_id),
        .s_spike_ready     (router_input_ready),
        .m_spike_valid     (router_spike_valid),
        .m_spike_dest_id   (router_spike_dest_id),
        .m_spike_weight    (router_spike_weight),
        .m_spike_exc_inh   (router_spike_exc_inh),
        .m_spike_ready     (router_spike_ready),
        .config_we         (router_config_we),
        .config_addr       (router_config_addr),
        .config_data       (router_config_data),
        .config_cmd_valid  (1'b0),
        .config_cmd_addr   (32'd0),
        .config_cmd_data   (32'd0),
        .config_readdata   (router_config_rdata),
        .routed_spike_count(routed_spike_count),
        .router_busy       (router_busy),
        .fifo_overflow     (fifo_overflow_unused)
    );

    lif_neuron_array #(
        .NUM_NEURONS        (NUM_NEURONS),
        .NUM_AXONS          (NUM_AXONS),
        .DATA_WIDTH         (DATA_WIDTH),
        .WEIGHT_WIDTH       (WEIGHT_WIDTH),
        .THRESHOLD_WIDTH    (THRESHOLD_WIDTH),
        .LEAK_WIDTH         (LEAK_WIDTH),
        .REFRAC_WIDTH       (REFRAC_WIDTH),
        .NUM_PARALLEL_UNITS (NUM_PARALLEL_UNITS),
        .SPIKE_BUFFER_DEPTH (SPIKE_BUFFER_DEPTH),
        .USE_BRAM           (1),
        .USE_DSP            (1)
    ) u_neuron_array (
        .clk                    (clk),
        .rst_n                  (rst_n & ~hls_reset[0]),
        .enable                 (hls_enable[0]),
        .s_axis_spike_valid     (router_spike_valid),
        .s_axis_spike_dest_id   (router_spike_dest_id),
        .s_axis_spike_weight    (router_spike_weight),
        .s_axis_spike_exc_inh   (router_spike_exc_inh),
        .s_axis_spike_ready     (router_spike_ready),
        .m_axis_spike_valid     (neuron_spike_valid),
        .m_axis_spike_neuron_id (neuron_spike_id),
        .m_axis_spike_ready     (neuron_spike_ready_wire),
        .config_we              (1'b0),
        .config_addr            ({NEURON_ID_WIDTH{1'b0}}),
        .config_data            (32'd0),
        .global_threshold       (threshold_out),
        .global_leak_rate       (leak_rate_out[LEAK_WIDTH-1:0]),
        .global_refrac_period   (8'd3),
        .spike_count            (neuron_spike_count),
        .array_busy             (neuron_array_busy),
        .throughput_counter     (neuron_throughput_counter_unused),
        .active_neurons         (active_neurons_unused)
    );

    
    
    
    localparam SPIKE_OUT_FIFO_DEPTH = 32;
    localparam SPIKE_OUT_FIFO_AW    = $clog2(SPIKE_OUT_FIFO_DEPTH);
    localparam SPIKE_OUT_FIFO_DW    = HLS_NEURON_ID_WIDTH + WEIGHT_WIDTH;
    localparam [SPIKE_OUT_FIFO_AW-1:0] SPIKE_OUT_FIFO_LAST = {SPIKE_OUT_FIFO_AW{1'b1}};

    reg [SPIKE_OUT_FIFO_DW-1:0] spike_out_fifo_mem [0:SPIKE_OUT_FIFO_DEPTH-1];
    reg [SPIKE_OUT_FIFO_AW-1:0] spike_out_fifo_wr_ptr;
    reg [SPIKE_OUT_FIFO_AW-1:0] spike_out_fifo_rd_ptr;
    reg [SPIKE_OUT_FIFO_AW:0] spike_out_fifo_count;
    reg spike_out_ready_d;
    reg neuron_spike_valid_d;
    reg [NEURON_ID_WIDTH-1:0] neuron_spike_id_d;

    wire spike_out_fifo_empty = (spike_out_fifo_count == 0);
    wire spike_out_fifo_full  = (spike_out_fifo_count == SPIKE_OUT_FIFO_DEPTH);
    wire neuron_spike_payload_changed = (neuron_spike_id != neuron_spike_id_d);
    wire neuron_spike_event = neuron_spike_valid &&
                              (~neuron_spike_valid_d || neuron_spike_payload_changed);
    wire [HLS_NEURON_ID_WIDTH-1:0] neuron_spike_id_hls =
        neuron_spike_id[HLS_NEURON_ID_WIDTH-1:0];
    wire [WEIGHT_WIDTH-1:0] neuron_spike_weight_hls = {{(WEIGHT_WIDTH-1){1'b0}}, 1'b1};
    wire spike_out_fifo_push = neuron_spike_event && !spike_out_fifo_full;
    wire spike_out_ready_toggle = hls_spike_out_ready[0] ^ spike_out_ready_d;
    wire spike_out_fifo_pop = spike_out_ready_toggle && !spike_out_fifo_empty;
    wire [SPIKE_OUT_FIFO_DW-1:0] spike_out_fifo_head =
        spike_out_fifo_mem[spike_out_fifo_rd_ptr];
    wire [SPIKE_OUT_FIFO_AW-1:0] spike_out_fifo_wr_ptr_next =
        (spike_out_fifo_wr_ptr == SPIKE_OUT_FIFO_LAST)
        ? {SPIKE_OUT_FIFO_AW{1'b0}}
        : (spike_out_fifo_wr_ptr + 1'b1);
    wire [SPIKE_OUT_FIFO_AW-1:0] spike_out_fifo_rd_ptr_next =
        (spike_out_fifo_rd_ptr == SPIKE_OUT_FIFO_LAST)
        ? {SPIKE_OUT_FIFO_AW{1'b0}}
        : (spike_out_fifo_rd_ptr + 1'b1);

    always @(posedge clk) begin
        if (!rst_n || hls_reset[0] || !hls_enable[0]) begin
            spike_out_fifo_wr_ptr <= {SPIKE_OUT_FIFO_AW{1'b0}};
            spike_out_fifo_rd_ptr <= {SPIKE_OUT_FIFO_AW{1'b0}};
            spike_out_fifo_count  <= {(SPIKE_OUT_FIFO_AW+1){1'b0}};
            spike_out_ready_d     <= 1'b0;
            neuron_spike_valid_d  <= 1'b0;
            neuron_spike_id_d     <= {NEURON_ID_WIDTH{1'b0}};
        end else begin
            spike_out_ready_d <= hls_spike_out_ready[0];
            neuron_spike_valid_d <= neuron_spike_valid;
            if (neuron_spike_valid) begin
                neuron_spike_id_d <= neuron_spike_id;
            end

            if (spike_out_fifo_push) begin
                spike_out_fifo_mem[spike_out_fifo_wr_ptr] <= {neuron_spike_id_hls, neuron_spike_weight_hls};
                spike_out_fifo_wr_ptr <= spike_out_fifo_wr_ptr_next;
            end
            if (spike_out_fifo_pop) begin
                spike_out_fifo_rd_ptr <= spike_out_fifo_rd_ptr_next;
            end

            case ({spike_out_fifo_push, spike_out_fifo_pop})
                2'b10: spike_out_fifo_count <= spike_out_fifo_count + 1'b1;
                2'b01: spike_out_fifo_count <= spike_out_fifo_count - 1'b1;
                default: spike_out_fifo_count <= spike_out_fifo_count;
            endcase
        end
    end

    assign hls_spike_out_valid     = !spike_out_fifo_empty;
    assign hls_spike_out_neuron_id = spike_out_fifo_head[SPIKE_OUT_FIFO_DW-1:WEIGHT_WIDTH];
    assign hls_spike_out_weight    = spike_out_fifo_head[WEIGHT_WIDTH-1:0];

    assign rtl_to_hls_spike_valid = hls_spike_out_valid[0];
    assign rtl_to_hls_spike_id    = hls_spike_out_neuron_id;

    assign snn_ready = ~router_busy & ~neuron_array_busy;
    assign snn_busy  = router_busy | neuron_array_busy;
    assign hls_snn_enable = hls_enable[0];
    assign hls_snn_reset  = hls_reset[0];
    assign hls_threshold  = threshold_out;
    assign hls_leak_rate  = leak_rate_out;

endmodule
