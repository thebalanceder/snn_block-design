











`timescale 1ns / 1ps

module tb_snn_boardless_hls_rtl_sim;

    localparam CLK_PERIOD = 10;
    localparam HLS_ID_WIDTH = 8;
    localparam AXI_ADDR_WIDTH = 8;
    localparam [9:0] PRE_NEURON_ID = 10'd0;
    localparam [9:0] POST_NEURON_ID = 10'd1;

    
    localparam [7:0] REG_AP_CTRL     = 8'h00;
    localparam [7:0] REG_CTRL        = 8'h10;
    localparam [7:0] REG_CONFIG      = 8'h18;
    localparam [7:0] REG_MODE        = 8'h20;
    localparam [7:0] REG_TIME_STEPS  = 8'h28;
    localparam [7:0] REG_LEARN_0     = 8'h30;
    localparam [7:0] REG_LEARN_1     = 8'h34;
    localparam [7:0] REG_LEARN_2     = 8'h38;
    localparam [7:0] REG_LEARN_3     = 8'h3c;
    localparam [7:0] REG_LEARN_4     = 8'h40;
    localparam [7:0] REG_WEIGHT_SUM  = 8'h80;
    localparam [7:0] REG_VERSION     = 8'h90;

    reg clk;
    reg rst_n;

    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    
    reg                         s_axi_ctrl_AWVALID;
    wire                        s_axi_ctrl_AWREADY;
    reg  [AXI_ADDR_WIDTH-1:0]   s_axi_ctrl_AWADDR;
    reg                         s_axi_ctrl_WVALID;
    wire                        s_axi_ctrl_WREADY;
    reg  [31:0]                 s_axi_ctrl_WDATA;
    reg  [3:0]                  s_axi_ctrl_WSTRB;
    reg                         s_axi_ctrl_ARVALID;
    wire                        s_axi_ctrl_ARREADY;
    reg  [AXI_ADDR_WIDTH-1:0]   s_axi_ctrl_ARADDR;
    wire                        s_axi_ctrl_RVALID;
    reg                         s_axi_ctrl_RREADY;
    wire [31:0]                 s_axi_ctrl_RDATA;
    wire [1:0]                  s_axi_ctrl_RRESP;
    wire                        s_axi_ctrl_BVALID;
    reg                         s_axi_ctrl_BREADY;
    wire [1:0]                  s_axi_ctrl_BRESP;
    wire                        interrupt;

    
    reg  [31:0] s_axis_spikes_TDATA;
    reg         s_axis_spikes_TVALID;
    wire        s_axis_spikes_TREADY;
    reg  [3:0]  s_axis_spikes_TKEEP;
    reg  [3:0]  s_axis_spikes_TSTRB;
    reg  [0:0]  s_axis_spikes_TUSER;
    reg  [0:0]  s_axis_spikes_TLAST;
    reg  [0:0]  s_axis_spikes_TID;
    reg  [0:0]  s_axis_spikes_TDEST;

    reg  [31:0] s_axis_weights_TDATA;
    reg         s_axis_weights_TVALID;
    wire        s_axis_weights_TREADY;
    reg  [3:0]  s_axis_weights_TKEEP;
    reg  [3:0]  s_axis_weights_TSTRB;
    reg  [0:0]  s_axis_weights_TUSER;
    reg  [0:0]  s_axis_weights_TLAST;
    reg  [0:0]  s_axis_weights_TID;
    reg  [0:0]  s_axis_weights_TDEST;

    wire [31:0] m_axis_spikes_TDATA;
    wire        m_axis_spikes_TVALID;
    reg         m_axis_spikes_TREADY;
    wire [3:0]  m_axis_spikes_TKEEP;
    wire [3:0]  m_axis_spikes_TSTRB;
    wire [0:0]  m_axis_spikes_TUSER;
    wire [0:0]  m_axis_spikes_TLAST;
    wire [0:0]  m_axis_spikes_TID;
    wire [0:0]  m_axis_spikes_TDEST;

    wire [31:0] m_axis_weights_TDATA;
    wire        m_axis_weights_TVALID;
    reg         m_axis_weights_TREADY;
    wire [3:0]  m_axis_weights_TKEEP;
    wire [3:0]  m_axis_weights_TSTRB;
    wire [0:0]  m_axis_weights_TUSER;
    wire [0:0]  m_axis_weights_TLAST;
    wire [0:0]  m_axis_weights_TID;
    wire [0:0]  m_axis_weights_TDEST;

    
    reg         router_config_we;
    reg [31:0] router_config_addr;
    reg [31:0] router_config_data;
    wire [31:0] router_config_rdata;

    
    wire [31:0] routed_spike_count;
    wire [31:0] neuron_spike_count;
    wire        router_busy;
    wire        neuron_array_busy;
    wire        snn_ready;
    wire        snn_busy;
    wire        hls_snn_enable;
    wire        hls_snn_reset;
    wire [15:0] hls_threshold;
    wire [15:0] hls_leak_rate;
    wire        hls_to_rtl_spike_event;
    wire [HLS_ID_WIDTH-1:0] hls_to_rtl_spike_id;
    wire        rtl_to_hls_spike_valid;
    wire [HLS_ID_WIDTH-1:0] rtl_to_hls_spike_id;

    snn_boardless_hls_rtl_sim_top #(
        .NUM_NEURONS(256),
        .NUM_AXONS(256),
        .HLS_NEURON_ID_WIDTH(8),
        .NEURON_ID_WIDTH(8)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .s_axi_ctrl_AWVALID(s_axi_ctrl_AWVALID),
        .s_axi_ctrl_AWREADY(s_axi_ctrl_AWREADY),
        .s_axi_ctrl_AWADDR(s_axi_ctrl_AWADDR),
        .s_axi_ctrl_WVALID(s_axi_ctrl_WVALID),
        .s_axi_ctrl_WREADY(s_axi_ctrl_WREADY),
        .s_axi_ctrl_WDATA(s_axi_ctrl_WDATA),
        .s_axi_ctrl_WSTRB(s_axi_ctrl_WSTRB),
        .s_axi_ctrl_ARVALID(s_axi_ctrl_ARVALID),
        .s_axi_ctrl_ARREADY(s_axi_ctrl_ARREADY),
        .s_axi_ctrl_ARADDR(s_axi_ctrl_ARADDR),
        .s_axi_ctrl_RVALID(s_axi_ctrl_RVALID),
        .s_axi_ctrl_RREADY(s_axi_ctrl_RREADY),
        .s_axi_ctrl_RDATA(s_axi_ctrl_RDATA),
        .s_axi_ctrl_RRESP(s_axi_ctrl_RRESP),
        .s_axi_ctrl_BVALID(s_axi_ctrl_BVALID),
        .s_axi_ctrl_BREADY(s_axi_ctrl_BREADY),
        .s_axi_ctrl_BRESP(s_axi_ctrl_BRESP),
        .interrupt(interrupt),
        .s_axis_spikes_TDATA(s_axis_spikes_TDATA),
        .s_axis_spikes_TVALID(s_axis_spikes_TVALID),
        .s_axis_spikes_TREADY(s_axis_spikes_TREADY),
        .s_axis_spikes_TKEEP(s_axis_spikes_TKEEP),
        .s_axis_spikes_TSTRB(s_axis_spikes_TSTRB),
        .s_axis_spikes_TUSER(s_axis_spikes_TUSER),
        .s_axis_spikes_TLAST(s_axis_spikes_TLAST),
        .s_axis_spikes_TID(s_axis_spikes_TID),
        .s_axis_spikes_TDEST(s_axis_spikes_TDEST),
        .s_axis_weights_TDATA(s_axis_weights_TDATA),
        .s_axis_weights_TVALID(s_axis_weights_TVALID),
        .s_axis_weights_TREADY(s_axis_weights_TREADY),
        .s_axis_weights_TKEEP(s_axis_weights_TKEEP),
        .s_axis_weights_TSTRB(s_axis_weights_TSTRB),
        .s_axis_weights_TUSER(s_axis_weights_TUSER),
        .s_axis_weights_TLAST(s_axis_weights_TLAST),
        .s_axis_weights_TID(s_axis_weights_TID),
        .s_axis_weights_TDEST(s_axis_weights_TDEST),
        .m_axis_spikes_TDATA(m_axis_spikes_TDATA),
        .m_axis_spikes_TVALID(m_axis_spikes_TVALID),
        .m_axis_spikes_TREADY(m_axis_spikes_TREADY),
        .m_axis_spikes_TKEEP(m_axis_spikes_TKEEP),
        .m_axis_spikes_TSTRB(m_axis_spikes_TSTRB),
        .m_axis_spikes_TUSER(m_axis_spikes_TUSER),
        .m_axis_spikes_TLAST(m_axis_spikes_TLAST),
        .m_axis_spikes_TID(m_axis_spikes_TID),
        .m_axis_spikes_TDEST(m_axis_spikes_TDEST),
        .m_axis_weights_TDATA(m_axis_weights_TDATA),
        .m_axis_weights_TVALID(m_axis_weights_TVALID),
        .m_axis_weights_TREADY(m_axis_weights_TREADY),
        .m_axis_weights_TKEEP(m_axis_weights_TKEEP),
        .m_axis_weights_TSTRB(m_axis_weights_TSTRB),
        .m_axis_weights_TUSER(m_axis_weights_TUSER),
        .m_axis_weights_TLAST(m_axis_weights_TLAST),
        .m_axis_weights_TID(m_axis_weights_TID),
        .m_axis_weights_TDEST(m_axis_weights_TDEST),
        .router_config_we(router_config_we),
        .router_config_addr(router_config_addr),
        .router_config_data(router_config_data),
        .router_config_rdata(router_config_rdata),
        .routed_spike_count(routed_spike_count),
        .neuron_spike_count(neuron_spike_count),
        .router_busy(router_busy),
        .neuron_array_busy(neuron_array_busy),
        .snn_ready(snn_ready),
        .snn_busy(snn_busy),
        .hls_snn_enable(hls_snn_enable),
        .hls_snn_reset(hls_snn_reset),
        .hls_threshold(hls_threshold),
        .hls_leak_rate(hls_leak_rate),
        .hls_to_rtl_spike_event(hls_to_rtl_spike_event),
        .hls_to_rtl_spike_id(hls_to_rtl_spike_id),
        .rtl_to_hls_spike_valid(rtl_to_hls_spike_valid),
        .rtl_to_hls_spike_id(rtl_to_hls_spike_id)
    );

    integer pass_count;
    integer fail_count;
    integer hls_to_rtl_count;
    integer rtl_to_hls_count;
    integer host_spike_count;
    reg [31:0] last_host_spike;
    reg [HLS_ID_WIDTH-1:0] last_rtl_spike_id;

    always @(posedge clk) begin
        if (hls_to_rtl_spike_event) begin
            hls_to_rtl_count = hls_to_rtl_count + 1;
            $display("[TRACE] HLS->RTL spike id=%0d time=%0t", hls_to_rtl_spike_id, $time);
        end
        if (dut.spike_out_fifo_push) begin
            rtl_to_hls_count = rtl_to_hls_count + 1;
            last_rtl_spike_id = rtl_to_hls_spike_id;
            $display("[TRACE] RTL->HLS post spike id=%0d time=%0t", rtl_to_hls_spike_id, $time);
        end
        if (m_axis_spikes_TVALID && m_axis_spikes_TREADY) begin
            host_spike_count = host_spike_count + 1;
            last_host_spike = m_axis_spikes_TDATA;
            $display("[TRACE] HLS host output spike data=0x%08x id=%0d time=%0t",
                     m_axis_spikes_TDATA, m_axis_spikes_TDATA[9:0], $time);
        end
    end

    task automatic check;
        input [8*96-1:0] desc;
        input condition;
    begin
        if (condition) begin
            $display("[PASS] %0s", desc);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] %0s", desc);
            fail_count = fail_count + 1;
        end
    end
    endtask

    task automatic axi_write;
        input [7:0] addr;
        input [31:0] data;
        integer timeout;
    begin
        @(posedge clk);
        s_axi_ctrl_AWADDR  <= addr;
        s_axi_ctrl_AWVALID <= 1'b1;
        timeout = 0;
        while (!s_axi_ctrl_AWREADY && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        @(posedge clk);
        s_axi_ctrl_AWVALID <= 1'b0;

        s_axi_ctrl_WDATA  <= data;
        s_axi_ctrl_WSTRB  <= 4'hF;
        s_axi_ctrl_WVALID <= 1'b1;
        timeout = 0;
        while (!s_axi_ctrl_WREADY && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        @(posedge clk);
        s_axi_ctrl_WVALID <= 1'b0;

        s_axi_ctrl_BREADY <= 1'b1;
        timeout = 0;
        while (!s_axi_ctrl_BVALID && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        @(posedge clk);
        s_axi_ctrl_BREADY <= 1'b0;
    end
    endtask

    task automatic axi_read;
        input [7:0] addr;
        output [31:0] data;
        integer timeout;
    begin
        @(posedge clk);
        s_axi_ctrl_ARADDR  <= addr;
        s_axi_ctrl_ARVALID <= 1'b1;
        timeout = 0;
        while (!s_axi_ctrl_ARREADY && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        @(posedge clk);
        s_axi_ctrl_ARVALID <= 1'b0;

        s_axi_ctrl_RREADY <= 1'b1;
        timeout = 0;
        while (!s_axi_ctrl_RVALID && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        data = s_axi_ctrl_RDATA;
        @(posedge clk);
        s_axi_ctrl_RREADY <= 1'b0;
    end
    endtask

    task automatic wait_hls_done;
        input integer max_cycles;
        integer waited;
        reg [31:0] ap_ctrl;
    begin
        waited = 0;
        ap_ctrl = 32'd0;
        while (waited < max_cycles && ap_ctrl[1] == 1'b0) begin
            repeat (1000) @(posedge clk);
            waited = waited + 1000;
            axi_read(8'h00, ap_ctrl);
        end
        $display("[INFO] wait_hls_done waited %0d cycles ap_ctrl=0x%08x", waited, ap_ctrl);
        check("HLS transaction completed", ap_ctrl[1] == 1'b1);
    end
    endtask

    task automatic router_write;
        input [31:0] addr;
        input [31:0] data;
    begin
        @(posedge clk);
        router_config_addr <= addr;
        router_config_data <= data;
        router_config_we   <= 1'b1;
        @(posedge clk);
        router_config_we   <= 1'b0;
        repeat (2) @(posedge clk);
    end
    endtask

    function [31:0] make_spike_packet;
        input [9:0] neuron_id;
        input [7:0] weight;
        input [13:0] timestamp;
    begin
        make_spike_packet = {timestamp, weight, neuron_id};
    end
    endfunction

    task automatic send_spike_packet;
        input [9:0] neuron_id;
        input [7:0] weight;
        input [13:0] timestamp;
        integer timeout;
    begin
        @(posedge clk);
        s_axis_spikes_TDATA  <= make_spike_packet(neuron_id, weight, timestamp);
        s_axis_spikes_TKEEP  <= 4'hF;
        s_axis_spikes_TSTRB  <= 4'hF;
        s_axis_spikes_TLAST  <= 1'b1;
        s_axis_spikes_TVALID <= 1'b1;
        timeout = 0;
        while (!s_axis_spikes_TREADY && timeout < 2000000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        check("HLS AXIS spike input accepted", timeout < 2000000);
        @(posedge clk);
        s_axis_spikes_TVALID <= 1'b0;
    end
    endtask

    task automatic wait_for_host_spike_id;
        input [9:0] expected_id;
        input integer max_cycles;
        integer waited;
        integer before_count;
    begin
        waited = 0;
        before_count = host_spike_count;
        while (waited < max_cycles &&
               !(host_spike_count > before_count && last_host_spike[9:0] == expected_id)) begin
            @(posedge clk);
            waited = waited + 1;
        end
        $display("[INFO] wait_for_host_spike_id id=%0d waited=%0d host_spikes=%0d",
                 expected_id, waited, host_spike_count);
        check("HLS observed and streamed natural RTL output spike",
              host_spike_count > before_count && last_host_spike[9:0] == expected_id);
    end
    endtask

    task automatic expect_no_rtl_spike_id;
        input [9:0] blocked_id;
        input integer max_cycles;
        output reg no_spike_seen;
        integer waited;
        integer before_count;
        integer seen;
    begin
        waited = 0;
        before_count = rtl_to_hls_count;
        seen = 0;
        while (waited < max_cycles && seen == 0) begin
            @(posedge clk);
            waited = waited + 1;
            if (rtl_to_hls_count > before_count && last_rtl_spike_id == blocked_id[HLS_ID_WIDTH-1:0]) begin
                seen = 1;
            end
        end
        no_spike_seen = (seen == 0);
        $display("[INFO] expect_no_rtl_spike_id id=%0d waited=%0d no_spike=%0d",
                 blocked_id, waited, no_spike_seen);
        check("Baseline weak RTL weight does not fire output neuron", no_spike_seen);
    end
    endtask

    task automatic wait_for_rtl_spike_id;
        input [9:0] expected_id;
        input integer max_cycles;
        output reg found;
        integer waited;
        integer before_count;
    begin
        waited = 0;
        before_count = rtl_to_hls_count;
        found = 1'b0;
        while (waited < max_cycles && !found) begin
            @(posedge clk);
            waited = waited + 1;
            if (rtl_to_hls_count > before_count && last_rtl_spike_id == expected_id[HLS_ID_WIDTH-1:0]) begin
                found = 1'b1;
            end
        end
        $display("[INFO] wait_for_rtl_spike_id id=%0d waited=%0d found=%0d",
                 expected_id, waited, found);
        check("Learned RTL weight fires output neuron", found);
    end
    endtask

    task automatic capture_checkpoint_column;
        input [7:0] target_column;
        output reg found;
        output reg signed [7:0] weight;
        integer cyc;
        reg [7:0] column;
        reg signed [7:0] w;
    begin
        found = 1'b0;
        weight = 8'sd0;
        for (cyc = 0; cyc < 40000 && !found; cyc = cyc + 1) begin
            @(posedge clk);
            if (m_axis_weights_TVALID && m_axis_weights_TREADY) begin
                
                
                
                column = m_axis_weights_TDATA[15:8];
                w = m_axis_weights_TDATA[23:16];
                if (column == target_column) begin
                    found = 1'b1;
                    weight = w;
                    $display("[TRACE] Checkpoint column %0d weight=%0d data=0x%08x time=%0t",
                             target_column, w, m_axis_weights_TDATA, $time);
                end
            end
        end
    end
    endtask

    task automatic initialize_signals;
    begin
        s_axi_ctrl_AWVALID = 1'b0;
        s_axi_ctrl_AWADDR  = 8'd0;
        s_axi_ctrl_WVALID  = 1'b0;
        s_axi_ctrl_WDATA   = 32'd0;
        s_axi_ctrl_WSTRB   = 4'hF;
        s_axi_ctrl_ARVALID = 1'b0;
        s_axi_ctrl_ARADDR  = 8'd0;
        s_axi_ctrl_RREADY  = 1'b0;
        s_axi_ctrl_BREADY  = 1'b0;

        s_axis_spikes_TDATA  = 32'd0;
        s_axis_spikes_TVALID = 1'b0;
        s_axis_spikes_TKEEP  = 4'hF;
        s_axis_spikes_TSTRB  = 4'hF;
        s_axis_spikes_TUSER  = 1'b0;
        s_axis_spikes_TLAST  = 1'b0;
        s_axis_spikes_TID    = 1'b0;
        s_axis_spikes_TDEST  = 1'b0;

        s_axis_weights_TDATA  = 32'd0;
        s_axis_weights_TVALID = 1'b0;
        s_axis_weights_TKEEP  = 4'hF;
        s_axis_weights_TSTRB  = 4'hF;
        s_axis_weights_TUSER  = 1'b0;
        s_axis_weights_TLAST  = 1'b0;
        s_axis_weights_TID    = 1'b0;
        s_axis_weights_TDEST  = 1'b0;

        m_axis_spikes_TREADY  = 1'b1;
        m_axis_weights_TREADY = 1'b1;

        router_config_we   = 1'b0;
        router_config_addr = 32'd0;
        router_config_data = 32'd0;

        pass_count = 0;
        fail_count = 0;
        hls_to_rtl_count = 0;
        rtl_to_hls_count = 0;
        host_spike_count = 0;
        last_host_spike = 32'd0;
        last_rtl_spike_id = {HLS_ID_WIDTH{1'b0}};
    end
    endtask

    initial begin
        reg [31:0] read_data;
        reg [31:0] weight_sum;
        reg checkpoint_pre_col_found;
        reg checkpoint_post_col_found;
        reg signed [7:0] checkpoint_pre_col_weight;
        reg signed [7:0] checkpoint_post_col_weight;
        reg [31:0] conn_word;
        reg no_weak_spike;
        reg learned_rtl_spike_found;
        reg [7:0] learned_router_weight;

        $display("============================================================");
        $display(" Boardless HLS + RTL simulation");
        $display(" generated snn_top_hls + spike_router + lif_neuron_array");
        $display("============================================================");

        initialize_signals;
        rst_n = 1'b0;
        repeat (40) @(posedge clk);
        rst_n = 1'b1;
        repeat (20) @(posedge clk);

        
        
        axi_write(REG_TIME_STEPS, 32'd1);              
        axi_write(REG_CONFIG, {16'd0, 16'd8});         
        axi_write(REG_MODE, 32'd0);                    
        axi_write(REG_CTRL, 32'd0);                    
        axi_write(REG_AP_CTRL, 32'h0000_0001);         
        wait_hls_done(3_000_000);

        axi_read(REG_TIME_STEPS, read_data);
        $display("[INFO] HLS time_steps_reg readback = 0x%08x", read_data);
        check("Generated HLS AXI-Lite register path works", read_data == 32'd1);
        axi_read(REG_VERSION, read_data);
        $display("[INFO] HLS version_reg = 0x%08x", read_data);

        
        conn_word = {6'd0, 1'b1, 1'b1, 8'd8, 8'd0, POST_NEURON_ID[7:0]};
        router_write(32'h0000_0000, conn_word);
        router_write(32'h0100_0000, 32'd1);   
        $display("[INFO] Router conn[0][0] = 0x%08x", conn_word);

        
        axi_write(REG_LEARN_0, {16'd0, 16'd2048});  
        axi_write(REG_LEARN_1, {16'd20, 16'd20});   
        axi_write(REG_LEARN_2, {16'd256, 16'd50});  
        axi_write(REG_LEARN_3, 32'd0);              
        axi_write(REG_LEARN_4, 32'd0);

        
        axi_write(REG_MODE, 32'd1);              
        axi_write(REG_CTRL, 32'h0000_0009);      
        axi_write(REG_AP_CTRL, 32'h0000_0081);   
        repeat (2000) @(posedge clk);

        check("HLS drives RTL enable", hls_snn_enable == 1'b1);
        check("HLS threshold reaches RTL", hls_threshold == 16'd8);

        send_spike_packet(PRE_NEURON_ID, 8'd8, 14'd1);
        wait_for_host_spike_id(POST_NEURON_ID, 2_000_000);

        repeat (20000) @(posedge clk);
        axi_read(REG_WEIGHT_SUM, weight_sum);
        $display("[INFO] HLS sampled weight_sum_reg = %0d (0x%08x)", weight_sum, weight_sum);
        check("HLS STDP changed internal weight sample", weight_sum != 32'd0);

        
        
        axi_write(REG_MODE, 32'd2);              
        axi_write(REG_CTRL, 32'h0000_0011);      
        repeat (1000) @(posedge clk);
        capture_checkpoint_column(PRE_NEURON_ID[7:0], checkpoint_pre_col_found, checkpoint_pre_col_weight);
        capture_checkpoint_column(POST_NEURON_ID[7:0], checkpoint_post_col_found, checkpoint_post_col_weight);
        check("HLS checkpoint stream produced pre/post columns",
              checkpoint_pre_col_found && checkpoint_post_col_found);
        check("Checkpoint learned post column weight is non-zero after STDP",
              checkpoint_post_col_found && checkpoint_post_col_weight != 0);

        
        
        
        
        
        axi_write(REG_MODE, 32'd0);              
        axi_write(REG_CTRL, 32'h0000_0001);      
        repeat (5000) @(posedge clk);

        conn_word = {6'd0, 1'b1, 1'b1, 8'd1, 8'd0, POST_NEURON_ID[7:0]};
        router_write(32'h0000_0000, conn_word);
        router_write(32'h0100_0000, 32'd1);
        $display("[INFO] Router weak conn[0][0] = 0x%08x", conn_word);
        send_spike_packet(PRE_NEURON_ID, 8'd8, 14'd2);
        expect_no_rtl_spike_id(POST_NEURON_ID, 200000, no_weak_spike);

        learned_router_weight = checkpoint_post_col_weight[7:0];
        conn_word = {6'd0, 1'b1, 1'b1, learned_router_weight, 8'd0, POST_NEURON_ID[7:0]};
        router_write(32'h0000_0000, conn_word);
        router_write(32'h0100_0000, 32'd1);
        $display("[INFO] Router learned conn[0][0] = 0x%08x learned_weight=%0d",
                 conn_word, learned_router_weight);
        send_spike_packet(PRE_NEURON_ID, 8'd8, 14'd3);
        wait_for_rtl_spike_id(POST_NEURON_ID, 2_000_000, learned_rtl_spike_found);
        check("Checkpointed HLS learned weight changes RTL spike behavior",
              no_weak_spike && learned_rtl_spike_found && checkpoint_post_col_weight > 8'sd1);

        check("HLS forwarded at least one input spike to RTL", hls_to_rtl_count >= 1);
        check("RTL returned at least one natural spike to HLS", rtl_to_hls_count >= 1);
        check("Router routed at least one spike", routed_spike_count >= 1);
        check("Neuron array fired at least one neuron", neuron_spike_count >= 1);

        $display("============================================================");
        $display(" Boardless HLS+RTL Results: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display(" HLS->RTL spikes=%0d RTL->HLS spikes=%0d host_spikes=%0d",
                 hls_to_rtl_count, rtl_to_hls_count, host_spike_count);
        $display(" routed_spike_count=%0d neuron_spike_count=%0d weight_sum=%0d",
                 routed_spike_count, neuron_spike_count, weight_sum);
        $display("============================================================");

        if (fail_count != 0) begin
            $display("*** BOARDLESS HLS+RTL SIM FAILED ***");
            $finish(1);
        end else begin
            $display("*** BOARDLESS HLS+RTL SIM PASSED ***");
            $finish(0);
        end
    end

    initial begin
        #150000000; 
        $display("[ERROR] Boardless HLS+RTL simulation timed out");
        $finish(2);
    end

endmodule
