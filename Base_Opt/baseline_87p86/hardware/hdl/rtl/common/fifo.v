









`timescale 1ns / 1ps

module fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16,
    parameter ALMOST_FULL_THRESHOLD = DEPTH - 2,
    parameter ALMOST_EMPTY_THRESHOLD = 2
)(
    input  wire                     clk,
    input  wire                     rst_n,
    
    
    input  wire                     wr_en,
    input  wire [DATA_WIDTH-1:0]    wr_data,
    output wire                     full,
    output wire                     almost_full,
    
    
    input  wire                     rd_en,
    output reg  [DATA_WIDTH-1:0]    rd_data,
    output wire                     empty,
    output wire                     almost_empty,
    
    
    output wire [$clog2(DEPTH):0]   count,
    output reg                      overflow,
    output reg                      underflow
);

    
    localparam ADDR_WIDTH = $clog2(DEPTH);
    
    
    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
    
    
    reg [ADDR_WIDTH:0] wr_ptr;
    reg [ADDR_WIDTH:0] rd_ptr;
    
    
    wire [ADDR_WIDTH:0] wr_ptr_next;
    wire [ADDR_WIDTH:0] rd_ptr_next;
    wire wr_en_qualified;
    wire rd_en_qualified;
    
    
    assign wr_ptr_next = wr_ptr + 1'b1;
    assign rd_ptr_next = rd_ptr + 1'b1;
    
    
    assign full = (wr_ptr[ADDR_WIDTH] != rd_ptr[ADDR_WIDTH]) && 
                  (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);
    assign empty = (wr_ptr == rd_ptr);
    
    
    wire [ADDR_WIDTH:0] count_raw;
    assign count_raw = wr_ptr - rd_ptr;
    assign count = count_raw;
    
    
    assign almost_full = (count >= ALMOST_FULL_THRESHOLD);
    assign almost_empty = (count <= ALMOST_EMPTY_THRESHOLD);
    
    
    assign wr_en_qualified = wr_en && !full;
    assign rd_en_qualified = rd_en && !empty;
    
    
    always @(posedge clk) begin
        if (!rst_n) begin
            wr_ptr <= 0;
        end else begin
            if (wr_en_qualified) begin
                mem[wr_ptr[ADDR_WIDTH-1:0]] <= wr_data;
                wr_ptr <= wr_ptr_next;
            end
        end
    end
    
    
    always @(posedge clk) begin
        if (!rst_n) begin
            rd_ptr <= 0;
            rd_data <= 0;
        end else begin
            if (rd_en_qualified) begin
                rd_data <= mem[rd_ptr[ADDR_WIDTH-1:0]];
                rd_ptr <= rd_ptr_next;
            end
        end
    end
    
    
    always @(posedge clk) begin
        if (!rst_n) begin
            overflow <= 1'b0;
            underflow <= 1'b0;
        end else begin
            if (wr_en && full)
                overflow <= 1'b1;
            if (rd_en && empty)
                underflow <= 1'b1;
        end
    end

endmodule
