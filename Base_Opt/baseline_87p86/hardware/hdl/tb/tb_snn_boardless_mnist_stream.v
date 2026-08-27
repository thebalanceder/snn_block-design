







`timescale 1ns / 1ps

module tb_snn_boardless_mnist_stream;

    localparam CLK_PERIOD = 10;
    localparam HLS_ID_WIDTH = 8;
    localparam AXI_ADDR_WIDTH = 8;
    localparam NUM_INPUTS = 196;
    localparam [9:0] OUTPUT_NEURON_ID = 10'd200;
    localparam MAX_EVENTS = 4096;
    localparam MAX_IMAGES = 32;

    localparam [7:0] REG_AP_CTRL     = 8'h00;
    localparam [7:0] REG_CTRL        = 8'h10;
    localparam [7:0] REG_CONFIG      = 8'h18;
    localparam [7:0] REG_MODE        = 8'h20;
    localparam [7:0] REG_TIME_STEPS  = 8'h28;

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
    integer sim_cycle;
    integer event_count;
    integer image_count;
    integer hls_to_rtl_count;
    integer host_spike_count;
    integer natural_output_spikes;
    integer first_cycle;
    integer last_cycle;
    integer active_image;
    integer input_spikes_per_image [0:MAX_IMAGES-1];
    integer output_spikes_per_image [0:MAX_IMAGES-1];
    integer first_input_cycle [0:MAX_IMAGES-1];
    integer first_output_cycle [0:MAX_IMAGES-1];
    integer label_per_image [0:MAX_IMAGES-1];
    integer event_cycle [0:MAX_EVENTS-1];
    integer event_neuron [0:MAX_EVENTS-1];
    integer event_weight [0:MAX_EVENTS-1];
    integer event_image [0:MAX_EVENTS-1];
    integer event_label [0:MAX_EVENTS-1];

    always @(posedge clk) begin
        if (!rst_n) begin
            sim_cycle <= 0;
        end else begin
            sim_cycle <= sim_cycle + 1;
        end

        if (hls_to_rtl_spike_event) begin
            hls_to_rtl_count = hls_to_rtl_count + 1;
        end

        if (dut.spike_out_fifo_push && rtl_to_hls_spike_id == OUTPUT_NEURON_ID[7:0]) begin
            natural_output_spikes = natural_output_spikes + 1;
            if (active_image >= 0 && active_image < MAX_IMAGES) begin
                output_spikes_per_image[active_image] = output_spikes_per_image[active_image] + 1;
                if (first_output_cycle[active_image] < 0) begin
                    first_output_cycle[active_image] = sim_cycle;
                end
            end
        end

        if (m_axis_spikes_TVALID && m_axis_spikes_TREADY) begin
            host_spike_count = host_spike_count + 1;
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
            axi_read(REG_AP_CTRL, ap_ctrl);
        end
        $display("[INFO] wait_hls_done waited %0d cycles ap_ctrl=0x%08x", waited, ap_ctrl);
        check("HLS initialization completed", ap_ctrl[1] == 1'b1);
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
        if (timeout >= 2000000) begin
            $display("[ERROR] AXIS spike input timed out for neuron %0d", neuron_id);
            fail_count = fail_count + 1;
        end
        @(posedge clk);
        s_axis_spikes_TVALID <= 1'b0;
    end
    endtask

    task automatic initialize_signals;
        integer i;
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
        sim_cycle = 0;
        event_count = 0;
        image_count = 0;
        hls_to_rtl_count = 0;
        host_spike_count = 0;
        natural_output_spikes = 0;
        first_cycle = -1;
        last_cycle = -1;
        active_image = -1;
        for (i = 0; i < MAX_IMAGES; i = i + 1) begin
            input_spikes_per_image[i] = 0;
            output_spikes_per_image[i] = 0;
            first_input_cycle[i] = -1;
            first_output_cycle[i] = -1;
            label_per_image[i] = -1;
        end
    end
    endtask

    task automatic load_events;
        integer fh;
        integer code;
        integer cyc;
        integer nid;
        integer wt;
        integer img;
        integer lbl;
    begin
        fh = $fopen("boardless_mnist14_spikes_10.mem", "r");
        if (fh == 0) begin
            $display("[ERROR] Could not open boardless_mnist14_spikes_10.mem");
            fail_count = fail_count + 1;
        end else begin
            while (!$feof(fh) && event_count < MAX_EVENTS) begin
                code = $fscanf(fh, "%d %d %d %d %d\n", cyc, nid, wt, img, lbl);
                if (code == 5) begin
                    event_cycle[event_count] = cyc;
                    event_neuron[event_count] = nid;
                    event_weight[event_count] = wt;
                    event_image[event_count] = img;
                    event_label[event_count] = lbl;
                    label_per_image[img] = lbl;
                    if (img + 1 > image_count) begin
                        image_count = img + 1;
                    end
                    event_count = event_count + 1;
                end
            end
            $fclose(fh);
        end
        $display("[INFO] Loaded MNIST-style events=%0d images=%0d", event_count, image_count);
        check("MNIST-style spike file loaded", event_count > 0 && image_count > 0);
    end
    endtask

    task automatic program_router_for_mnist;
        integer src;
        reg [31:0] conn_word;
    begin
        
        
        for (src = 0; src < NUM_INPUTS; src = src + 1) begin
            conn_word = {6'd0, 1'b1, 1'b1, 8'd4, 8'd0, OUTPUT_NEURON_ID[7:0]};
            router_write(src * 32, conn_word);
            router_write(32'h0100_0000 | src[7:0], 32'd1);
        end
        $display("[INFO] Programmed %0d router entries to output neuron %0d", NUM_INPUTS, OUTPUT_NEURON_ID);
    end
    endtask

    task automatic print_image_summary;
        input integer img;
        integer latency;
    begin
        latency = -1;
        if (first_input_cycle[img] >= 0 && first_output_cycle[img] >= 0) begin
            latency = first_output_cycle[img] - first_input_cycle[img];
        end
        $display("[MNIST_IMAGE] image=%0d label=%0d input_spikes=%0d output_spikes=%0d latency_cycles=%0d",
                 img, label_per_image[img], input_spikes_per_image[img],
                 output_spikes_per_image[img], latency);
    end
    endtask

    initial begin
        integer ev;
        integer current_img;
        integer img;
        integer benchmark_cycles;
        real throughput_images_per_s;
        reg [31:0] read_data;

        $display("============================================================");
        $display(" Boardless HLS + RTL MNIST-style spike stream demo");
        $display(" generated snn_top_hls + spike_router + lif_neuron_array");
        $display("============================================================");

        initialize_signals;
        load_events;

        rst_n = 1'b0;
        repeat (40) @(posedge clk);
        rst_n = 1'b1;
        repeat (20) @(posedge clk);

        axi_write(REG_TIME_STEPS, 32'd1);
        axi_write(REG_CONFIG, {16'd0, 16'd32});    
        axi_write(REG_MODE, 32'd0);                
        axi_write(REG_CTRL, 32'd0);
        axi_write(REG_AP_CTRL, 32'h0000_0001);
        wait_hls_done(3_000_000);

        axi_read(REG_TIME_STEPS, read_data);
        check("AXI-Lite control readback works", read_data == 32'd1);

        program_router_for_mnist;

        axi_write(REG_MODE, 32'd0);
        axi_write(REG_CTRL, 32'h0000_0001);
        axi_write(REG_AP_CTRL, 32'h0000_0081);     
        repeat (2000) @(posedge clk);
        check("HLS drives RTL enable for MNIST stream", hls_snn_enable == 1'b1);
        check("HLS threshold reaches RTL for MNIST stream", hls_threshold == 16'd32);

        current_img = -1;
        for (ev = 0; ev < event_count; ev = ev + 1) begin
            if (event_image[ev] != current_img) begin
                if (current_img >= 0) begin
                    repeat (3000) @(posedge clk);
                    print_image_summary(current_img);
                end
                current_img = event_image[ev];
                active_image = current_img;
            end

            if (first_cycle < 0) begin
                first_cycle = sim_cycle;
            end
            if (first_input_cycle[current_img] < 0) begin
                first_input_cycle[current_img] = sim_cycle;
            end

            input_spikes_per_image[current_img] = input_spikes_per_image[current_img] + 1;
            send_spike_packet(event_neuron[ev][9:0], event_weight[ev][7:0], event_cycle[ev][13:0]);
            repeat (6) @(posedge clk);
        end

        repeat (6000) @(posedge clk);
        if (current_img >= 0) begin
            print_image_summary(current_img);
        end
        active_image = -1;
        last_cycle = sim_cycle;

        benchmark_cycles = last_cycle - first_cycle;
        throughput_images_per_s = (image_count * 100000000.0) / benchmark_cycles;

        check("HLS accepted and forwarded MNIST-style spikes", hls_to_rtl_count >= event_count);
        check("Router routed MNIST-style spikes", routed_spike_count >= event_count);
        check("RTL LIF array produced MNIST-style output spikes", natural_output_spikes > 0);
        check("HLS observed RTL MNIST-style output spikes", host_spike_count > 0);

        $display("============================================================");
        $display(" Boardless MNIST Stream Results: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display(" images=%0d input_events=%0d hls_to_rtl=%0d routed=%0d natural_output_spikes=%0d host_spikes=%0d",
                 image_count, event_count, hls_to_rtl_count, routed_spike_count,
                 natural_output_spikes, host_spike_count);
        $display(" benchmark_cycles=%0d throughput_images_per_s_at_100MHz=%0f",
                 benchmark_cycles, throughput_images_per_s);
        $display("============================================================");

        if (fail_count != 0) begin
            $display("*** BOARDLESS MNIST STREAM SIM FAILED ***");
            $finish(1);
        end else begin
            $display("*** BOARDLESS MNIST STREAM SIM PASSED ***");
            $finish(0);
        end
    end

    initial begin
        #250000000;
        $display("[ERROR] Boardless MNIST stream simulation timed out");
        $finish(2);
    end

endmodule
