`timescale 1ns/1ps

`ifndef BENCH_NUM_IMAGES
`define BENCH_NUM_IMAGES 10
`endif

`ifndef BENCH_TIME_STEPS
`define BENCH_TIME_STEPS 1
`endif

module tb_hls_encoder_mnist_frames;
    localparam integer NUM_IMAGES = `BENCH_NUM_IMAGES;
    localparam integer TIME_STEPS = `BENCH_TIME_STEPS;
    localparam integer FRAME_WORDS = 196;
    localparam integer TOTAL_WORDS = NUM_IMAGES * FRAME_WORDS;

    localparam [7:0] REG_AP_CTRL  = 8'h00;
    localparam [7:0] REG_CTRL     = 8'h10;
    localparam [7:0] REG_CONFIG   = 8'h18;
    localparam [7:0] REG_MODE     = 8'h20;
    localparam [7:0] REG_TIMESTEP = 8'h28;
    localparam [7:0] REG_ENC0     = 8'h48;
    localparam [7:0] REG_ENC1     = 8'h4c;
    localparam [7:0] REG_ENC2     = 8'h50;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    always #5 clk = ~clk;

    reg [31:0] frame_mem [0:TOTAL_WORDS-1];
    reg [31:0] label_mem [0:NUM_IMAGES-1];

    reg [31:0] s_axis_spikes_TDATA;
    reg        s_axis_spikes_TVALID;
    wire       s_axis_spikes_TREADY;
    reg [3:0]  s_axis_spikes_TKEEP;
    reg [3:0]  s_axis_spikes_TSTRB;
    reg [0:0]  s_axis_spikes_TUSER;
    reg [0:0]  s_axis_spikes_TLAST;
    reg [0:0]  s_axis_spikes_TID;
    reg [0:0]  s_axis_spikes_TDEST;

    reg [31:0] s_axis_data_TDATA;
    reg        s_axis_data_TVALID;
    wire       s_axis_data_TREADY;
    reg [3:0]  s_axis_data_TKEEP;
    reg [3:0]  s_axis_data_TSTRB;
    reg [0:0]  s_axis_data_TUSER;
    reg [0:0]  s_axis_data_TLAST;
    reg [0:0]  s_axis_data_TID;
    reg [0:0]  s_axis_data_TDEST;

    reg [31:0] s_axis_weights_TDATA;
    reg        s_axis_weights_TVALID;
    wire       s_axis_weights_TREADY;
    reg [3:0]  s_axis_weights_TKEEP;
    reg [3:0]  s_axis_weights_TSTRB;
    reg [0:0]  s_axis_weights_TUSER;
    reg [0:0]  s_axis_weights_TLAST;
    reg [0:0]  s_axis_weights_TID;
    reg [0:0]  s_axis_weights_TDEST;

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

    wire [0:0] spike_in_valid;
    wire [10:0] spike_in_neuron_id;
    wire [7:0] spike_in_weight;
    reg [0:0] spike_in_ready;
    reg [0:0] spike_out_valid;
    reg [10:0] spike_out_neuron_id;
    reg [7:0] spike_out_weight;
    wire [0:0] spike_out_ready;

    wire [0:0] learn_weight_valid;
    wire [3:0] learn_weight_group;
    wire [6:0] learn_weight_src;
    wire [6:0] learn_weight_dst;
    wire [7:0] learn_weight_data;
    wire [0:0] learn_weight_exc;
    wire [0:0] learn_weight_is_inter;
    wire [3:0] learn_weight_dst_group;
    wire [3:0] learn_weight_fanout_idx;
    reg [0:0] learn_weight_ready;

    wire [0:0] snn_enable;
    wire [0:0] snn_reset;
    wire [15:0] threshold_out;
    wire [15:0] leak_rate_out;
    reg [0:0] snn_ready;
    reg [0:0] snn_busy;

    reg        s_axi_ctrl_AWVALID;
    wire       s_axi_ctrl_AWREADY;
    reg [7:0]  s_axi_ctrl_AWADDR;
    reg        s_axi_ctrl_WVALID;
    wire       s_axi_ctrl_WREADY;
    reg [31:0] s_axi_ctrl_WDATA;
    reg [3:0]  s_axi_ctrl_WSTRB;
    reg        s_axi_ctrl_ARVALID;
    wire       s_axi_ctrl_ARREADY;
    reg [7:0]  s_axi_ctrl_ARADDR;
    wire       s_axi_ctrl_RVALID;
    reg        s_axi_ctrl_RREADY;
    wire [31:0] s_axi_ctrl_RDATA;
    wire [1:0]  s_axi_ctrl_RRESP;
    wire       s_axi_ctrl_BVALID;
    reg        s_axi_ctrl_BREADY;
    wire [1:0] s_axi_ctrl_BRESP;
    wire       interrupt;

    integer cycle_count;
    integer total_cycles;
    integer total_frame_accept_cycles;
    integer total_valid_cycles;
    integer total_unique_spikes;
    integer max_image_cycles;
    integer min_image_cycles;
    integer image_idx;
    integer fail_count;

    reg prev_spike_valid;
    reg [10:0] prev_spike_id;
    reg [7:0] prev_spike_weight;

    snn_top_hls u_dut (
        .ap_clk(clk),
        .ap_rst_n(rst_n),
        .s_axis_spikes_TDATA(s_axis_spikes_TDATA),
        .s_axis_spikes_TVALID(s_axis_spikes_TVALID),
        .s_axis_spikes_TREADY(s_axis_spikes_TREADY),
        .s_axis_spikes_TKEEP(s_axis_spikes_TKEEP),
        .s_axis_spikes_TSTRB(s_axis_spikes_TSTRB),
        .s_axis_spikes_TUSER(s_axis_spikes_TUSER),
        .s_axis_spikes_TLAST(s_axis_spikes_TLAST),
        .s_axis_spikes_TID(s_axis_spikes_TID),
        .s_axis_spikes_TDEST(s_axis_spikes_TDEST),
        .s_axis_data_TDATA(s_axis_data_TDATA),
        .s_axis_data_TVALID(s_axis_data_TVALID),
        .s_axis_data_TREADY(s_axis_data_TREADY),
        .s_axis_data_TKEEP(s_axis_data_TKEEP),
        .s_axis_data_TSTRB(s_axis_data_TSTRB),
        .s_axis_data_TUSER(s_axis_data_TUSER),
        .s_axis_data_TLAST(s_axis_data_TLAST),
        .s_axis_data_TID(s_axis_data_TID),
        .s_axis_data_TDEST(s_axis_data_TDEST),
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
        .spike_in_valid(spike_in_valid),
        .spike_in_neuron_id(spike_in_neuron_id),
        .spike_in_weight(spike_in_weight),
        .spike_in_ready(spike_in_ready),
        .spike_out_valid(spike_out_valid),
        .spike_out_neuron_id(spike_out_neuron_id),
        .spike_out_weight(spike_out_weight),
        .spike_out_ready(spike_out_ready),
        .learn_weight_valid(learn_weight_valid),
        .learn_weight_group(learn_weight_group),
        .learn_weight_src(learn_weight_src),
        .learn_weight_dst(learn_weight_dst),
        .learn_weight_data(learn_weight_data),
        .learn_weight_exc(learn_weight_exc),
        .learn_weight_is_inter(learn_weight_is_inter),
        .learn_weight_dst_group(learn_weight_dst_group),
        .learn_weight_fanout_idx(learn_weight_fanout_idx),
        .learn_weight_ready(learn_weight_ready),
        .snn_enable(snn_enable),
        .snn_reset(snn_reset),
        .threshold_out(threshold_out),
        .leak_rate_out(leak_rate_out),
        .snn_ready(snn_ready),
        .snn_busy(snn_busy),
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
        .interrupt(interrupt)
    );

    always @(posedge clk) begin
        if (!rst_n) begin
            cycle_count <= 0;
            prev_spike_valid <= 1'b0;
            prev_spike_id <= 11'd0;
            prev_spike_weight <= 8'd0;
        end else begin
            cycle_count <= cycle_count + 1;
            prev_spike_valid <= spike_in_valid[0];
            if (spike_in_valid[0]) begin
                prev_spike_id <= spike_in_neuron_id;
                prev_spike_weight <= spike_in_weight;
            end
        end
    end

    task automatic init_signals;
    begin
        s_axis_spikes_TDATA = 32'd0;
        s_axis_spikes_TVALID = 1'b0;
        s_axis_spikes_TKEEP = 4'hF;
        s_axis_spikes_TSTRB = 4'hF;
        s_axis_spikes_TUSER = 1'b0;
        s_axis_spikes_TLAST = 1'b0;
        s_axis_spikes_TID = 1'b0;
        s_axis_spikes_TDEST = 1'b0;

        s_axis_data_TDATA = 32'd0;
        s_axis_data_TVALID = 1'b0;
        s_axis_data_TKEEP = 4'hF;
        s_axis_data_TSTRB = 4'hF;
        s_axis_data_TUSER = 1'b0;
        s_axis_data_TLAST = 1'b0;
        s_axis_data_TID = 1'b0;
        s_axis_data_TDEST = 1'b0;

        s_axis_weights_TDATA = 32'd0;
        s_axis_weights_TVALID = 1'b0;
        s_axis_weights_TKEEP = 4'hF;
        s_axis_weights_TSTRB = 4'hF;
        s_axis_weights_TUSER = 1'b0;
        s_axis_weights_TLAST = 1'b0;
        s_axis_weights_TID = 1'b0;
        s_axis_weights_TDEST = 1'b0;

        m_axis_spikes_TREADY = 1'b1;
        m_axis_weights_TREADY = 1'b1;
        spike_in_ready = 1'b1;
        spike_out_valid = 1'b0;
        spike_out_neuron_id = 11'd0;
        spike_out_weight = 8'd0;
        learn_weight_ready = 1'b1;
        snn_ready = 1'b1;
        snn_busy = 1'b0;

        s_axi_ctrl_AWVALID = 1'b0;
        s_axi_ctrl_AWADDR = 8'd0;
        s_axi_ctrl_WVALID = 1'b0;
        s_axi_ctrl_WDATA = 32'd0;
        s_axi_ctrl_WSTRB = 4'hF;
        s_axi_ctrl_ARVALID = 1'b0;
        s_axi_ctrl_ARADDR = 8'd0;
        s_axi_ctrl_RREADY = 1'b0;
        s_axi_ctrl_BREADY = 1'b0;

        total_cycles = 0;
        total_frame_accept_cycles = 0;
        total_valid_cycles = 0;
        total_unique_spikes = 0;
        max_image_cycles = 0;
        min_image_cycles = 32'h7fffffff;
        fail_count = 0;
    end
    endtask

    task automatic axi_write;
        input [7:0] addr;
        input [31:0] data;
        integer timeout;
    begin
        @(posedge clk);
        s_axi_ctrl_AWADDR <= addr;
        s_axi_ctrl_AWVALID <= 1'b1;
        timeout = 0;
        while (!s_axi_ctrl_AWREADY && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        @(posedge clk);
        s_axi_ctrl_AWVALID <= 1'b0;

        s_axi_ctrl_WDATA <= data;
        s_axi_ctrl_WSTRB <= 4'hF;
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

    task automatic wait_ap_done;
        input integer max_cycles;
        output integer waited;
    begin
        waited = 0;
        while (!u_dut.ap_done && waited < max_cycles) begin
            @(posedge clk);
            waited = waited + 1;
        end
        if (waited >= max_cycles) begin
            $display("[ERROR] Timeout waiting for ap_done");
            fail_count = fail_count + 1;
        end
        @(posedge clk);
    end
    endtask

    task automatic warmup_initialize_hls;
        integer waited;
    begin
        axi_write(REG_CTRL, 32'd0);
        axi_write(REG_CONFIG, 32'd120);
        axi_write(REG_MODE, 32'd0);
        axi_write(REG_TIMESTEP, 32'd1);
        axi_write(REG_AP_CTRL, 32'h0000_0001);
        wait_ap_done(2000000, waited);
        $display("[INFO] Warm-up HLS initialization cycles=%0d", waited);
    end
    endtask

    task automatic configure_encoder;
    begin
        
        
        
        
        axi_write(REG_CTRL, 32'h0000_0001);
        axi_write(REG_CONFIG, 32'd120);
        axi_write(REG_MODE, 32'h0000_0100);
        axi_write(REG_TIMESTEP, TIME_STEPS[31:0]);
        axi_write(REG_ENC0, {16'd64, 12'd0, 4'd1});
        axi_write(REG_ENC1, {16'd784, 16'd0});
        axi_write(REG_ENC2, 32'd127);
    end
    endtask

    task automatic run_one_image;
        input integer img;
        integer base;
        integer word_idx;
        integer accepted;
        integer frame_start_cycle;
        integer frame_end_cycle;
        integer image_start_cycle;
        integer image_done_cycle;
        integer waited_done;
        integer valid_cycles;
        integer unique_spikes;
        integer first_spike_cycle;
        integer last_spike_cycle;
        reg [10:0] local_prev_id;
        reg [7:0] local_prev_weight;
        reg local_prev_valid;
        reg started;
    begin
        base = img * FRAME_WORDS;
        accepted = 0;
        valid_cycles = 0;
        unique_spikes = 0;
        first_spike_cycle = -1;
        last_spike_cycle = -1;
        local_prev_valid = 1'b0;
        local_prev_id = 11'd0;
        local_prev_weight = 8'd0;
        frame_start_cycle = -1;
        frame_end_cycle = -1;
        image_start_cycle = cycle_count;

        @(posedge clk);
        s_axis_data_TDATA <= frame_mem[base];
        s_axis_data_TLAST <= (FRAME_WORDS == 1);
        s_axis_data_TVALID <= 1'b1;

        fork
            begin : frame_sender
                word_idx = 0;
                while (word_idx < FRAME_WORDS) begin
                    @(posedge clk);
                    if (s_axis_data_TVALID && s_axis_data_TREADY) begin
                        if (accepted == 0) frame_start_cycle = cycle_count;
                        accepted = accepted + 1;
                        word_idx = word_idx + 1;
                        if (word_idx < FRAME_WORDS) begin
                            s_axis_data_TDATA <= frame_mem[base + word_idx];
                            s_axis_data_TLAST <= (word_idx == FRAME_WORDS - 1);
                            s_axis_data_TVALID <= 1'b1;
                        end else begin
                            frame_end_cycle = cycle_count;
                            s_axis_data_TVALID <= 1'b0;
                            s_axis_data_TLAST <= 1'b0;
                        end
                    end
                end
            end
            begin : hls_starter
                axi_write(REG_AP_CTRL, 32'h0000_0001);
            end
            begin : event_counter
                started = 1'b0;
                while (!started || !u_dut.ap_done) begin
                    @(posedge clk);
                    started = 1'b1;
                    if (spike_in_valid[0]) begin
                        valid_cycles = valid_cycles + 1;
                        if (!local_prev_valid ||
                            spike_in_neuron_id != local_prev_id ||
                            spike_in_weight != local_prev_weight) begin
                            unique_spikes = unique_spikes + 1;
                            if (first_spike_cycle < 0) first_spike_cycle = cycle_count;
                            last_spike_cycle = cycle_count;
                            local_prev_id = spike_in_neuron_id;
                            local_prev_weight = spike_in_weight;
                            local_prev_valid = 1'b1;
                        end
                    end else begin
                        local_prev_valid = 1'b0;
                    end
                end
            end
        join

        wait_ap_done(20, waited_done);
        image_done_cycle = cycle_count;
        if (accepted != FRAME_WORDS) begin
            $display("[ERROR] Image %0d accepted only %0d/%0d frame words", img, accepted, FRAME_WORDS);
            fail_count = fail_count + 1;
        end

        total_cycles = total_cycles + (image_done_cycle - image_start_cycle);
        total_frame_accept_cycles = total_frame_accept_cycles + (frame_end_cycle - frame_start_cycle + 1);
        total_valid_cycles = total_valid_cycles + valid_cycles;
        total_unique_spikes = total_unique_spikes + unique_spikes;
        if ((image_done_cycle - image_start_cycle) > max_image_cycles) max_image_cycles = image_done_cycle - image_start_cycle;
        if ((image_done_cycle - image_start_cycle) < min_image_cycles) min_image_cycles = image_done_cycle - image_start_cycle;

        $display("ENC_IMG image=%0d label=%0d cycles=%0d frame_accept_cycles=%0d valid_cycles=%0d unique_spikes=%0d first_spike_cycle=%0d last_spike_cycle=%0d",
                 img, label_mem[img], image_done_cycle - image_start_cycle,
                 frame_end_cycle - frame_start_cycle + 1, valid_cycles, unique_spikes,
                 first_spike_cycle, last_spike_cycle);
    end
    endtask

    initial begin
        $display("============================================================");
        $display(" HLS ENCODER MNIST FRAME BENCHMARK");
        $display(" images=%0d time_steps=%0d frame_words=%0d", NUM_IMAGES, TIME_STEPS, FRAME_WORDS);
        $display("============================================================");

        $readmemh("hls_encoder_mnist_frames.mem", frame_mem);
        $readmemh("hls_encoder_mnist_labels.mem", label_mem);
        init_signals();

        repeat (20) @(posedge clk);
        rst_n <= 1'b1;
        repeat (20) @(posedge clk);

        warmup_initialize_hls();
        configure_encoder();

        for (image_idx = 0; image_idx < NUM_IMAGES; image_idx = image_idx + 1) begin
            run_one_image(image_idx);
            repeat (10) @(posedge clk);
        end

        $display("ENC_SUMMARY images=%0d time_steps=%0d total_cycles=%0d avg_cycles_x100=%0d min_cycles=%0d max_cycles=%0d total_frame_accept_cycles=%0d avg_frame_accept_x100=%0d total_valid_cycles=%0d total_unique_spikes=%0d avg_unique_spikes_x100=%0d fail_count=%0d",
                 NUM_IMAGES, TIME_STEPS, total_cycles, (total_cycles * 100) / NUM_IMAGES,
                 min_image_cycles, max_image_cycles, total_frame_accept_cycles,
                 (total_frame_accept_cycles * 100) / NUM_IMAGES, total_valid_cycles,
                 total_unique_spikes, (total_unique_spikes * 100) / NUM_IMAGES, fail_count);

        if (fail_count == 0) begin
            $display("*** HLS ENCODER MNIST BENCHMARK COMPLETED ***");
            $finish;
        end
        $display("*** HLS ENCODER MNIST BENCHMARK FAILED ***");
        $finish(1);
    end
endmodule
