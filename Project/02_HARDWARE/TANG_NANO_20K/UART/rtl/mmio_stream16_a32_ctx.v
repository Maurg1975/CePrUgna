`timescale 1ns/1ps
`default_nettype none

// CePrUgna Dual Context STREAM MMIO v0.2.0 RC2
// Derived from accepted Network BREAK Transport Integration v0.1.0 RC1.
// Legacy DATA/STATUS/CTRL addresses and bits 0..2 remain compatible.
// Extension: STATUS bit3=context_active, bit4=context_is_tcp;
// CTRL write bit2 requests a safe context release after TX drain.
//
// Compatibility MMIO window for the existing resident loader and Shell.
// The production software-visible map remains unchanged:
//
//   DATA   +0/+1 : low byte read consumes RX; low byte write enqueues TX
//   STATUS +2/+3 : bit0 RX_READY, bit1 TX_READY, bit2 RX_OVERRUN
//   CTRL   +4/+5 : bit0 RX_OVERRUN; bit1 BREAK_CAUSE
//                  write bit0=1 clears RX_OVERRUN
//                  write bit1=1 clears BREAK_CAUSE
//
// Transport BREAK preserves the accepted standalone UART BREAK v0.1 semantics:
//
//   >=500 ms RX silence
//   ESC ESC ESC [ESC ...]
//   >=500 ms RX silence from the final ESC
//   -> break_request
//
// The guard/filter lives below the CPU-visible RX FIFO. The first three ESC
// bytes are withheld. Further ESC bytes extend the same armed candidate. A
// non-ESC before trailing silence cancels BREAK and replays the original three
// ESC bytes plus the invalidating byte; surplus ESC framing beyond the third is
// consumed, exactly matching the accepted UART BREAK behavior.
//
// Unlike the old UART-only implementation, the byte source here is an abstract
// ready/valid STREAM. Therefore the same BREAK gesture works over UART and over
// an already-established TCP/W5500 connection.
//
// TX aggregation remains unchanged from the accepted Shell/Loader v0.1 system.
module mmio_stream16_a32_ctx #(
    parameter [31:0] BASE_ADDR = 32'hFFFF_FF00,
    parameter integer FIFO_DEPTH = 512,
    parameter integer PTR_W = 9,
    parameter integer MAX_BATCH = 240,
    parameter integer TX_GATHER_CLKS = 128,
    parameter integer BREAK_IDLE_CLKS = 13500000
)(
    input  wire        clk,
    input  wire        rst,

    input  wire        req,
    input  wire        ack,
    input  wire [31:0] addr,
    input  wire [1:0]  len,
    input  wire        we,
    input  wire [15:0] wdata,
    output wire        hit,
    output reg  [15:0] rdata,

    input  wire        session_up,

    input  wire [7:0]  stream_rx_data,
    input  wire        stream_rx_valid,
    output wire        stream_rx_ready,

    output wire [7:0]  stream_tx_data,
    output wire        stream_tx_valid,
    input  wire        stream_tx_ready,

    output wire        rx_ready,
    output wire        tx_ready,
    output wire        tx_idle,
    output reg         rx_overrun,

    input  wire        context_active,
    input  wire        context_is_tcp,
    output reg         context_release_request,

    input  wire        break_cause,
    output reg         break_request,
    output reg         break_clear
);
    localparam [31:0] DATA   = BASE_ADDR + 32'h0;
    localparam [31:0] STATUS = BASE_ADDR + 32'h2;
    localparam [31:0] CTRL   = BASE_ADDR + 32'h4;
    localparam [31:0] LAST   = BASE_ADDR + 32'h5;

    localparam [7:0] ESC_BYTE = 8'h1B;

    localparam [2:0]
        BR_IDLE   = 3'd0,
        BR_ESC1   = 3'd1,
        BR_ESC2   = 3'd2,
        BR_ESC3   = 3'd3,
        BR_REPLAY = 3'd4;

    assign hit = (addr >= BASE_ADDR) && (addr <= LAST);

    // ---------------------------------------------------------------------
    // CPU-visible RX FIFO.
    // ---------------------------------------------------------------------
    reg [7:0] rx_fifo [0:FIFO_DEPTH-1];
    reg [PTR_W-1:0] rx_wr_ptr;
    reg [PTR_W-1:0] rx_rd_ptr;
    reg [PTR_W:0] rx_count;

    wire cpu_rx_pop =
        req && ack && hit && !we &&
        (addr == DATA) && (len >= 2'd1) && (rx_count != 0);

    wire fifo_can_push = (rx_count < FIFO_DEPTH) || cpu_rx_pop;

    // ---------------------------------------------------------------------
    // BREAK guard/filter.
    // ---------------------------------------------------------------------
    reg [2:0]  br_state;
    reg [23:0] rx_idle_count;
    reg [2:0]  replay_esc_remaining;
    reg        replay_tail_valid;
    reg [7:0]  replay_tail_data;

    wire idle_500ms = (rx_idle_count >= BREAK_IDLE_CLKS-1);

    // When the FIFO is full, a first guarded ESC may still be consumed so BREAK
    // remains a recovery path even when software is not draining RX.
    wire first_break_esc =
        (br_state == BR_IDLE) &&
        stream_rx_valid &&
        (stream_rx_data == ESC_BYTE) &&
        idle_500ms;

    assign stream_rx_ready =
        session_up &&
        ((br_state == BR_REPLAY) ? 1'b0 :
         (br_state == BR_IDLE)   ? (first_break_esc ? 1'b1 : fifo_can_push) :
                                   1'b1);

    wire stream_rx_fire = stream_rx_valid && stream_rx_ready;

    // Normal bytes are delivered directly. Candidate BREAK framing bytes are
    // withheld. Invalidated candidates are replayed later when FIFO space exists.
    wire normal_rx_push =
        (br_state == BR_IDLE) &&
        stream_rx_fire &&
        !((stream_rx_data == ESC_BYTE) && idle_500ms);

    wire replay_rx_push =
        (br_state == BR_REPLAY) &&
        fifo_can_push &&
        ((replay_esc_remaining != 0) || replay_tail_valid);

    wire rx_push = normal_rx_push || replay_rx_push;

    wire [7:0] rx_push_data =
        normal_rx_push ? stream_rx_data :
        (replay_esc_remaining != 0) ? ESC_BYTE :
                                      replay_tail_data;

    assign rx_ready = (rx_count != 0);

    // ---------------------------------------------------------------------
    // CPU -> transport TX FIFO / aggregation. Byte-identical policy to v0.1.
    // ---------------------------------------------------------------------
    reg [7:0] tx_fifo [0:FIFO_DEPTH-1];
    reg [PTR_W-1:0] tx_wr_ptr;
    reg [PTR_W-1:0] tx_rd_ptr;
    reg [PTR_W:0] tx_count;

    reg [15:0] tx_idle_count;
    reg        tx_draining;
    reg [8:0]  tx_drain_remaining;

    wire cpu_tx_push =
        req && ack && hit && we &&
        (addr == DATA) && (len >= 2'd1) && (tx_count < FIFO_DEPTH);

    assign stream_tx_valid =
        session_up && tx_draining &&
        (tx_drain_remaining != 0) && (tx_count != 0);
    assign stream_tx_data = tx_fifo[tx_rd_ptr];
    wire stream_tx_pop = stream_tx_valid && stream_tx_ready;

    assign tx_ready = (tx_count < FIFO_DEPTH);
    assign tx_idle = (tx_count == 0) && !tx_draining;

    function [7:0] read_byte;
        input [31:0] a;
        begin
            case (a)
                DATA+0:   read_byte = (rx_count != 0) ? rx_fifo[rx_rd_ptr] : 8'h00;
                DATA+1:   read_byte = 8'h00;
                STATUS+0: read_byte = {3'b0,context_is_tcp,context_active,rx_overrun,tx_ready,rx_ready};
                STATUS+1: read_byte = 8'h00;
                CTRL+0:   read_byte = {6'b0,break_cause,rx_overrun};
                CTRL+1:   read_byte = 8'h00;
                default:  read_byte = 8'h00;
            endcase
        end
    endfunction

    wire [31:0] addr1 = addr + 32'd1;

    always @(posedge clk) begin
        if (rst) begin
            rdata <= 16'h0000;

            rx_wr_ptr <= {PTR_W{1'b0}};
            rx_rd_ptr <= {PTR_W{1'b0}};
            rx_count <= {(PTR_W+1){1'b0}};
            rx_overrun <= 1'b0;

            br_state <= BR_IDLE;
            rx_idle_count <= 24'd0;
            replay_esc_remaining <= 3'd0;
            replay_tail_valid <= 1'b0;
            replay_tail_data <= 8'h00;
            break_request <= 1'b0;
            break_clear <= 1'b0;
            context_release_request <= 1'b0;

            tx_wr_ptr <= {PTR_W{1'b0}};
            tx_rd_ptr <= {PTR_W{1'b0}};
            tx_count <= {(PTR_W+1){1'b0}};
            tx_idle_count <= 16'd0;
            tx_draining <= 1'b0;
            tx_drain_remaining <= 9'd0;
        end else begin
            break_request <= 1'b0;
            break_clear <= 1'b0;
            context_release_request <= 1'b0;

            // RX activity timer. valid itself counts as activity even if a normal
            // byte is momentarily backpressured, preventing a false leading guard.
            if (stream_rx_valid)
                rx_idle_count <= 24'd0;
            else if (rx_idle_count < BREAK_IDLE_CLKS)
                rx_idle_count <= rx_idle_count + 24'd1;

            // Preserve v0.1 overrun diagnostic for ordinary FIFO backpressure,
            // but do not treat deliberate BREAK replay backpressure as overrun.
            if ((br_state == BR_IDLE) &&
                stream_rx_valid && !stream_rx_ready)
                rx_overrun <= 1'b1;

            // BREAK state machine.
            case (br_state)
                BR_IDLE: begin
                    replay_esc_remaining <= 3'd0;
                    replay_tail_valid <= 1'b0;

                    if (stream_rx_fire &&
                        (stream_rx_data == ESC_BYTE) &&
                        idle_500ms) begin
                        br_state <= BR_ESC1;
                    end
                end

                BR_ESC1: begin
                    if (stream_rx_fire) begin
                        if (stream_rx_data == ESC_BYTE) begin
                            br_state <= BR_ESC2;
                        end else begin
                            replay_esc_remaining <= 3'd1;
                            replay_tail_valid <= 1'b1;
                            replay_tail_data <= stream_rx_data;
                            br_state <= BR_REPLAY;
                        end
                    end else if (!stream_rx_valid && idle_500ms) begin
                        replay_esc_remaining <= 3'd1;
                        replay_tail_valid <= 1'b0;
                        br_state <= BR_REPLAY;
                    end
                end

                BR_ESC2: begin
                    if (stream_rx_fire) begin
                        if (stream_rx_data == ESC_BYTE) begin
                            br_state <= BR_ESC3;
                        end else begin
                            replay_esc_remaining <= 3'd2;
                            replay_tail_valid <= 1'b1;
                            replay_tail_data <= stream_rx_data;
                            br_state <= BR_REPLAY;
                        end
                    end else if (!stream_rx_valid && idle_500ms) begin
                        replay_esc_remaining <= 3'd2;
                        replay_tail_valid <= 1'b0;
                        br_state <= BR_REPLAY;
                    end
                end

                BR_ESC3: begin
                    if (stream_rx_fire) begin
                        if (stream_rx_data == ESC_BYTE) begin
                            // 3+ ESC: every additional ESC extends trailing guard.
                            br_state <= BR_ESC3;
                        end else begin
                            replay_esc_remaining <= 3'd3;
                            replay_tail_valid <= 1'b1;
                            replay_tail_data <= stream_rx_data;
                            br_state <= BR_REPLAY;
                        end
                    end else if (!stream_rx_valid && idle_500ms) begin
                        break_request <= 1'b1;
                        br_state <= BR_IDLE;
                    end
                end

                BR_REPLAY: begin
                    if (replay_rx_push) begin
                        if (replay_esc_remaining != 0) begin
                            if (replay_esc_remaining == 3'd1) begin
                                replay_esc_remaining <= 3'd0;
                                if (!replay_tail_valid)
                                    br_state <= BR_IDLE;
                            end else begin
                                replay_esc_remaining <=
                                    replay_esc_remaining - 3'd1;
                            end
                        end else if (replay_tail_valid) begin
                            replay_tail_valid <= 1'b0;
                            br_state <= BR_IDLE;
                        end
                    end else if ((replay_esc_remaining == 0) &&
                                 !replay_tail_valid) begin
                        br_state <= BR_IDLE;
                    end
                end

                default: br_state <= BR_IDLE;
            endcase

            // RX FIFO update, including bounded replay.
            if (rx_push) begin
                rx_fifo[rx_wr_ptr] <= rx_push_data;
                rx_wr_ptr <= rx_wr_ptr + {{(PTR_W-1){1'b0}},1'b1};
            end
            if (cpu_rx_pop)
                rx_rd_ptr <= rx_rd_ptr + {{(PTR_W-1){1'b0}},1'b1};

            case ({rx_push,cpu_rx_pop})
                2'b10: rx_count <= rx_count + {{PTR_W{1'b0}},1'b1};
                2'b01: rx_count <= rx_count - {{PTR_W{1'b0}},1'b1};
                default: rx_count <= rx_count;
            endcase

            // TX path unchanged.
            if (cpu_tx_push) begin
                tx_fifo[tx_wr_ptr] <= wdata[7:0];
                tx_wr_ptr <= tx_wr_ptr + {{(PTR_W-1){1'b0}},1'b1};
            end
            if (stream_tx_pop)
                tx_rd_ptr <= tx_rd_ptr + {{(PTR_W-1){1'b0}},1'b1};

            case ({cpu_tx_push,stream_tx_pop})
                2'b10: tx_count <= tx_count + {{PTR_W{1'b0}},1'b1};
                2'b01: tx_count <= tx_count - {{PTR_W{1'b0}},1'b1};
                default: tx_count <= tx_count;
            endcase

            if (!tx_draining) begin
                if (cpu_tx_push) begin
                    tx_idle_count <= 16'd0;
                end else if (tx_count != 0) begin
                    if (tx_idle_count < TX_GATHER_CLKS)
                        tx_idle_count <= tx_idle_count + 1'b1;
                end else begin
                    tx_idle_count <= 16'd0;
                end

                if ((tx_count != 0) &&
                    ((tx_count >= MAX_BATCH) ||
                     (tx_idle_count >= TX_GATHER_CLKS-1))) begin
                    tx_draining <= 1'b1;
                    tx_idle_count <= 16'd0;
                    if (tx_count >= MAX_BATCH)
                        tx_drain_remaining <= MAX_BATCH;
                    else
                        tx_drain_remaining <= tx_count[8:0];
                end
            end else if (stream_tx_pop) begin
                if (tx_drain_remaining == 9'd1) begin
                    tx_draining <= 1'b0;
                    tx_drain_remaining <= 9'd0;
                    tx_idle_count <= 16'd0;
                end else begin
                    tx_drain_remaining <= tx_drain_remaining - 1'b1;
                end
            end

            if (req && ack && hit && !we) begin
                rdata[7:0]  <= (len >= 2'd1) ? read_byte(addr)  : 8'h00;
                rdata[15:8] <= (len >= 2'd2) ? read_byte(addr1) : 8'h00;
            end

            if (req && ack && hit && we && (addr == CTRL) && (len >= 2'd1)) begin
                if (wdata[0])
                    rx_overrun <= 1'b0;
                if (wdata[1])
                    break_clear <= 1'b1;
                if (wdata[2])
                    context_release_request <= 1'b1;
            end
        end
    end
endmodule

`default_nettype wire
