// snn_top_wrapper.v
// Wraps the HLS-generated snn_top_hls IP for the KV260 Block Design.
// Connects AXI Lite control interface and tie-offs unused AXI stream ports.
//
// Connections:
//   - s_axi_ctrl -> axi_smc/M00_AXI (AXI Lite)
//   - ap_clk -> zynq_pl_clk0 (100 MHz)
//   - ap_rst_n -> peripheral_aresetn (active low reset)
//   - interrupt -> PL_IRQ[0] (interrupt output)
//   - snn_enable -> tied to '0' (enabled by AXI register)
//   - snn_reset -> tied to '0' (reset by AXI register)
//   - All input streams tied to constants
//   - All output streams left unconnected (for future expansion)

`timescale 1ns / 1ps

module snn_top_wrapper (
    // AXI Lite Control Interface
    input  wire                    s_axi_ctrl_aclk,
    input  wire                    s_axi_ctrl_aresetn,
    input  wire [11:0]             s_axi_ctrl_awaddr,
    input  wire                    s_axi_ctrl_awvalid,
    output wire                    s_axi_ctrl_awready,
    input  wire [31:0]             s_axi_ctrl_wdata,
    input  wire [3:0]              s_axi_ctrl_wstrb,
    input  wire                    s_axi_ctrl_wvalid,
    output wire                    s_axi_ctrl_wready,
    output wire [1:0]              s_axi_ctrl_bresp,
    output wire                    s_axi_ctrl_bvalid,
    input  wire                    s_axi_ctrl_bready,
    input  wire [11:0]             s_axi_ctrl_araddr,
    input  wire                    s_axi_ctrl_arvalid,
    output wire                    s_axi_ctrl_arready,
    output wire [31:0]             s_axi_ctrl_rdata,
    output wire [1:0]              s_axi_ctrl_rresp,
    output wire                    s_axi_ctrl_rvalid,
    input  wire                    s_axi_ctrl_rready,

    // Clock and Reset
    input  wire                    ap_clk,
    input  wire                    ap_rst_n,

    // Interrupt
    output wire                    interrupt,

    // Control Signals (tied off - controlled via AXI registers)
    output wire [0:0]              snn_enable,
    output wire [0:0]              snn_reset,

    // Threshold and Leak Rate Outputs
    output wire [15:0]             threshold_out,
    output wire [15:0]             leak_rate_out,

    // Spike Input Stream (AXI Stream - input to SNN)
    input  wire                    s_axis_spikes_tvalid,
    output wire                    s_axis_spikes_tready,
    input  wire [31:0]             s_axis_spikes_tdata,
    input  wire [0:0]              s_axis_spikes_tlast,
    input  wire [3:0]              s_axis_spikes_tkeep,
    input  wire [3:0]              s_axis_spikes_tstrb,
    input  wire [0:0]              s_axis_spikes_tuser,
    input  wire [0:0]              s_axis_spikes_tid,
    input  wire [0:0]              s_axis_spikes_tdest,

    // Spike Output Stream (AXI Stream - output from SNN)
    output wire [31:0]             m_axis_spikes_tdata,
    output wire                    m_axis_spikes_tvalid,
    input  wire                    m_axis_spikes_tready,
    output wire [0:0]              m_axis_spikes_tlast,
    output wire [3:0]              m_axis_spikes_tkeep,
    output wire [3:0]              m_axis_spikes_tstrb,
    output wire [0:0]              m_axis_spikes_tuser,
    output wire [0:0]              m_axis_spikes_tid,
    output wire [0:0]              m_axis_spikes_tdest,

    // Data Input Stream (AXI Stream)
    input  wire                    s_axis_data_tvalid,
    output wire                    s_axis_data_tready,
    input  wire [31:0]             s_axis_data_tdata,
    input  wire [0:0]              s_axis_data_tlast,
    input  wire [3:0]              s_axis_data_tkeep,
    input  wire [3:0]              s_axis_data_tstrb,
    input  wire [0:0]              s_axis_data_tuser,
    input  wire [0:0]              s_axis_data_tid,
    input  wire [0:0]              s_axis_data_tdest,

    // Weight Input Stream (AXI Stream)
    input  wire                    s_axis_weights_tvalid,
    output wire                    s_axis_weights_tready,
    input  wire [31:0]             s_axis_weights_tdata,
    input  wire [0:0]              s_axis_weights_tlast,
    input  wire [3:0]              s_axis_weights_tkeep,
    input  wire [3:0]              s_axis_weights_tstrb,
    input  wire [0:0]              s_axis_weights_tuser,
    input  wire [0:0]              s_axis_weights_tdest,

    // Spike Interface (for external spike I/O)
    output wire [0:0]              spike_in_valid,
    output wire [7:0]              spike_in_neuron_id,
    output wire [7:0]              spike_in_weight,
    input  wire [0:0]              spike_in_ready,
    input  wire [0:0]              spike_out_valid,
    input  wire [7:0]              spike_out_neuron_id,
    input  wire [7:0]              spike_out_weight,
    output wire [0:0]              spike_out_ready,

    // Ready and Busy Status
    input  wire [0:0]              snn_ready,
    input  wire [0:0]              snn_busy,

    // Weight Output Stream (AXI Stream)
    output wire [31:0]             m_axis_weights_tdata,
    output wire                    m_axis_weights_tvalid,
    input  wire                    m_axis_weights_tready,
    output wire [3:0]              m_axis_weights_tkeep,
    output wire [3:0]              m_axis_weights_tstrb,
    output wire [0:0]              m_axis_weights_tuser,
    output wire [0:0]              m_axis_weights_tlast,
    output wire [0:0]              m_axis_weights_tid,
    output wire [0:0]              m_axis_weights_tdest
);

    // Tie off control signals (enable/disable/reset via AXI registers)
    assign snn_enable    = 1'b0;
    assign snn_reset     = 1'b0;

    // Tie off input stream ready signals (don't accept data)
    assign s_axis_spikes_tready   = 1'b0;
    assign s_axis_data_tready     = 1'b0;
    assign s_axis_weights_tready  = 1'b0;

    // Tie off unused output stream fields
    assign m_axis_spikes_tkeep    = 4'b0;
    assign m_axis_spikes_tstrb    = 4'b0;
    assign m_axis_spikes_tuser    = 1'b0;
    assign m_axis_spikes_tid      = 1'b0;
    assign m_axis_spikes_tdest    = 1'b0;
    assign m_axis_weights_tkeep   = 4'b0;
    assign m_axis_weights_tstrb   = 4'b0;
    assign m_axis_weights_tuser   = 1'b0;
    assign m_axis_weights_tid     = 1'b0;
    assign m_axis_weights_tdest   = 1'b0;

    // Instantiate the HLS-generated snn_top_hls IP
    snn_top_hls snn_top_hls_inst (
        .ap_clk        (ap_clk),
        .ap_rst_n      (ap_rst_n),

        // AXI Lite Control Interface
        .s_axi_ctrl_AWADDR      (s_axi_ctrl_awaddr),
        .s_axi_ctrl_AWVALID     (s_axi_ctrl_awvalid),
        .s_axi_ctrl_AWREADY     (s_axi_ctrl_awready),
        .s_axi_ctrl_WDATA       (s_axi_ctrl_wdata),
        .s_axi_ctrl_WSTRB       (s_axi_ctrl_wstrb),
        .s_axi_ctrl_WVALID      (s_axi_ctrl_wvalid),
        .s_axi_ctrl_WREADY      (s_axi_ctrl_wready),
        .s_axi_ctrl_BRESP       (s_axi_ctrl_bresp),
        .s_axi_ctrl_BVALID      (s_axi_ctrl_bvalid),
        .s_axi_ctrl_BREADY      (s_axi_ctrl_bready),
        .s_axi_ctrl_ARADDR      (s_axi_ctrl_araddr),
        .s_axi_ctrl_ARVALID     (s_axi_ctrl_arvalid),
        .s_axi_ctrl_ARREADY     (s_axi_ctrl_arready),
        .s_axi_ctrl_RDATA       (s_axi_ctrl_rdata),
        .s_axi_ctrl_RRESP       (s_axi_ctrl_rresp),
        .s_axi_ctrl_RVALID      (s_axi_ctrl_rvalid),
        .s_axi_ctrl_RREADY      (s_axi_ctrl_rready),

        // Interrupt
        .interrupt      (interrupt),

        // Control Signals
        .snn_enable     (snn_enable),
        .snn_reset      (snn_reset),
        .threshold_out  (threshold_out),
        .leak_rate_out  (leak_rate_out),

        // Spike Input Stream
        .s_axis_spikes_TDATA    (s_axis_spikes_tdata),
        .s_axis_spikes_TVALID   (s_axis_spikes_tvalid),
        .s_axis_spikes_TREADY   (s_axis_spikes_tready),
        .s_axis_spikes_TKEEP    (4'b1111),
        .s_axis_spikes_TSTRB    (4'b1111),
        .s_axis_spikes_TUSER    (1'b0),
        .s_axis_spikes_TLAST    (s_axis_spikes_tlast),
        .s_axis_spikes_TID      (1'b0),
        .s_axis_spikes_TDEST    (1'b0),

        // Spike Output Stream
        .m_axis_spikes_TDATA    (m_axis_spikes_tdata),
        .m_axis_spikes_TVALID   (m_axis_spikes_tvalid),
        .m_axis_spikes_TREADY   (m_axis_spikes_tready),
        .m_axis_spikes_TKEEP    (m_axis_spikes_tkeep),
        .m_axis_spikes_TSTRB    (m_axis_spikes_tstrb),
        .m_axis_spikes_TUSER    (m_axis_spikes_tuser),
        .m_axis_spikes_TLAST    (m_axis_spikes_tlast),
        .m_axis_spikes_TID      (m_axis_spikes_tid),
        .m_axis_spikes_TDEST    (m_axis_spikes_tdest),

        // Data Input Stream
        .s_axis_data_TDATA  (s_axis_data_tdata),
        .s_axis_data_TVALID (s_axis_data_tvalid),
        .s_axis_data_TREADY (s_axis_data_tready),
        .s_axis_data_TKEEP  (4'b1111),
        .s_axis_data_TSTRB  (4'b1111),
        .s_axis_data_TUSER  (1'b0),
        .s_axis_data_TLAST  (s_axis_data_tlast),
        .s_axis_data_TID    (1'b0),
        .s_axis_data_TDEST  (1'b0),

        // Weight Input Stream
        .s_axis_weights_TDATA  (s_axis_weights_tdata),
        .s_axis_weights_TVALID (s_axis_weights_tvalid),
        .s_axis_weights_TREADY (s_axis_weights_tready),
        .s_axis_weights_TKEEP  (4'b1111),
        .s_axis_weights_TSTRB  (4'b1111),
        .s_axis_weights_TUSER  (1'b0),
        .s_axis_weights_TLAST  (s_axis_weights_tlast),
        .s_axis_weights_TID    (1'b0),
        .s_axis_weights_TDEST  (s_axis_weights_tdest),

        // Weight Output Stream
        .m_axis_weights_TDATA  (m_axis_weights_tdata),
        .m_axis_weights_TVALID (m_axis_weights_tvalid),
        .m_axis_weights_TREADY (m_axis_weights_tready),
        .m_axis_weights_TKEEP  (m_axis_weights_tkeep),
        .m_axis_weights_TSTRB  (m_axis_weights_tstrb),
        .m_axis_weights_TUSER  (m_axis_weights_tuser),
        .m_axis_weights_TLAST  (m_axis_weights_tlast),
        .m_axis_weights_TID    (m_axis_weights_tid),
        .m_axis_weights_TDEST  (m_axis_weights_tdest),

        // Spike Interface
        .spike_in_valid     (spike_in_valid),
        .spike_in_neuron_id (spike_in_neuron_id),
        .spike_in_weight    (spike_in_weight),
        .spike_in_ready     (spike_in_ready),
        .spike_out_valid    (spike_out_valid),
        .spike_out_neuron_id(spike_out_neuron_id),
        .spike_out_weight   (spike_out_weight),
        .spike_out_ready    (spike_out_ready),

        // Status
        .snn_ready  (snn_ready),
        .snn_busy   (snn_busy)
    );

endmodule
