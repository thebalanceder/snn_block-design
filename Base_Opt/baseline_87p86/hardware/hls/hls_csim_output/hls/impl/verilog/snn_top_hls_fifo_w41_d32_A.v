





`timescale 1ns/1ps

(* DowngradeIPIdentifiedWarnings="yes" *) module snn_top_hls_fifo_w41_d32_A
#(parameter
    MEM_STYLE    = "auto",
    DATA_WIDTH   = 41,
    ADDR_WIDTH   = 5,
    DEPTH        = 32)
(
    
    input  wire                  clk,
    input  wire                  reset,

    
    output wire                  if_full_n,
    input  wire                  if_write_ce,
    input  wire                  if_write,
    input  wire [DATA_WIDTH-1:0] if_din,
    
    

    output wire                  if_empty_n,
    input  wire                  if_read_ce,
    input  wire                  if_read,
    output wire [DATA_WIDTH-1:0] if_dout
);

localparam 
    MEM_DEPTH    = DEPTH - 1,
    MEM_AWIDTH   = clog2(MEM_DEPTH);

    reg  [MEM_AWIDTH-1:0] waddr;
    reg  [MEM_AWIDTH-1:0] raddr;
    wire [MEM_AWIDTH-1:0] wnext;
    wire [MEM_AWIDTH-1:0] rnext;
    wire                  push;
    wire                  pop;
    reg  [MEM_AWIDTH:0]   mOutPtr;
    reg                   empty_n = 1'b0;
    reg                   full_n = 1'b1;
    

    wire                  pop_dout;
    reg  [ADDR_WIDTH:0]   num_data_cnt;
    reg                   dout_vld = 1'b0;


    snn_top_hls_fifo_w41_d32_A_ram 
    #(  .MEM_STYLE  (MEM_STYLE),
        .DATA_WIDTH (DATA_WIDTH),
        .ADDR_WIDTH (MEM_AWIDTH),
        .DEPTH      (MEM_DEPTH)
    ) U_snn_top_hls_fifo_w41_d32_A_ram (
        .clk        (clk),
        .reset      (reset),
        .we         (push),
        .waddr      (waddr),
        .din        (if_din),
        .raddr      (raddr),
        .rden       (pop),
        .dout       (if_dout)
    );


    function integer clog2;
        input integer x;
        integer n, m;
    begin
        n = 1;
        m = 2;
        while (m < x) begin
            n = n + 1;
            m = m * 2;
        end
        clog2 = n;
    end
    endfunction

    

    

    

    assign if_full_n  = full_n;
    assign if_empty_n = dout_vld;

    assign push       = full_n & if_write_ce & if_write;
    assign pop        = empty_n & (pop_dout | ~dout_vld);
    assign pop_dout   = dout_vld & if_read_ce & if_read;
    
    assign wnext      = !push                    ? waddr :
                        (waddr == MEM_DEPTH - 1) ? 1'b0  :
                        waddr + 1'b1;
    assign rnext      = !pop                     ? raddr :
                        (raddr == MEM_DEPTH - 1) ? 1'b0  :
                        raddr + 1'b1;

    
    always @(posedge clk) begin
        if (reset)
            waddr <= {MEM_AWIDTH{1'b0}};
        else
            waddr <= wnext;
    end

    
    always @(posedge clk) begin
        if (reset)
            raddr <= {MEM_AWIDTH{1'b0}};
        else
            raddr <= rnext;
    end

    
    always @(posedge clk) begin
        if (reset)
            mOutPtr <= {MEM_AWIDTH+1{1'b0}};
        else if (push & ~pop)
            mOutPtr <= mOutPtr + 1'b1;
        else if (~push & pop)
            mOutPtr <= mOutPtr - 1'b1;
    end

    
    always @(posedge clk) begin
        if (reset)
            full_n <= 1'b1;
        else if ((push & ~pop_dout) && (num_data_cnt == DEPTH - 1))
            full_n <= 1'b0;
        else if (~push & pop_dout)
            full_n <= 1'b1;
    end

    
    always @(posedge clk) begin
        if (reset)
            empty_n <= 1'b0;
        else if (push & ~pop)
            empty_n <= 1'b1;
        else if ((~push & pop) && (mOutPtr == 1))
            empty_n <= 1'b0;
    end

    

    

    

    

    
    always @(posedge clk) begin
        if (reset)
            num_data_cnt <= {ADDR_WIDTH+1{1'b0}};
        else if ( push & ~pop_dout)
            num_data_cnt <= num_data_cnt + 1'b1;
        else if (~push & pop_dout)
            num_data_cnt <= num_data_cnt - 1'b1;
    end

    

    
    always @(posedge clk) begin
        if (reset)
            dout_vld <= 1'b0;
        else if (pop)
            dout_vld <= 1'b1;
        else if (pop_dout)
            dout_vld <= 1'b0;
    end

endmodule


(* DowngradeIPIdentifiedWarnings="yes" *) module snn_top_hls_fifo_w41_d32_A_ram
#(parameter
    MEM_STYLE   = "auto",
    DATA_WIDTH  = 41,
    ADDR_WIDTH  = 5,
    DEPTH       = 32)
(
    input  wire                  clk,
    input  wire                  reset,
    input  wire                  we,
    input  wire [ADDR_WIDTH-1:0] waddr,
    input  wire [DATA_WIDTH-1:0] din,
    input  wire [ADDR_WIDTH-1:0] raddr,
    input  wire                  rden,
    output wire [DATA_WIDTH-1:0] dout
);

    (* ram_style = MEM_STYLE *)
    reg  [DATA_WIDTH-1:0] mem[0:DEPTH-1];
    reg  [DATA_WIDTH-1:0] mem_reg;

    always @(posedge clk) begin
        if (we)
            mem[waddr] <= din;
    end

    always @(posedge clk) begin
        if (reset)
            mem_reg <= 0;
        else if (rden)
            mem_reg <= mem[raddr];
    end

    assign dout = mem_reg;

endmodule
