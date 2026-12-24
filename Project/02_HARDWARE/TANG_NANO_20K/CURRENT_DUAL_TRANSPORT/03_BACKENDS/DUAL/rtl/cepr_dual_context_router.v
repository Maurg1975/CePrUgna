`timescale 1ns/1ps
`default_nettype none

// CePrUgna Dual Transport Runtime v0.2.0 RC2
// Context-preserving UART + TCP/W5500 stream router.
//
// RC2 fixes the physically observed queued-peer release race from RC1.  Once
// software requests a command-boundary release, RX from the old owner is gated
// immediately while its already queued TX response/prompt drains.  Software does
// not need to observe a transient CTX_NONE state before waiting for the next line.
//
// Unlike v0.1's idle-time ownership handoff, v0.2 uses an explicit software
// command boundary.  The selected transport remains active until the CPU writes
// CTRL bit2 through the extended legacy STREAM MMIO.  Release is acknowledged
// only when the common TX FIFO is completely empty, so response bytes can never
// migrate to the next transport.
//
// With no selected context, output is broadcast to UART and to an established
// TCP session.  This is intentionally limited to context-free output such as the
// next raw Shell prompt.  The first pending RX byte then selects one context.
// If both are pending, selection alternates from the last released context.
//
// LINKTERM remains sticky because the Shell does not request release while its
// LINK backend is active.  A second transport may queue RX data in its backend;
// it is not consumed until LINK CLOSE returns the Shell to a raw command boundary.
module cepr_dual_context_router(
    input  wire       clk,
    input  wire       rst,

    input  wire [7:0] uart_rx_data,
    input  wire       uart_rx_valid,
    output wire       uart_rx_ready,
    output wire [7:0] uart_tx_data,
    output wire       uart_tx_valid,
    input  wire       uart_tx_ready,

    input  wire [7:0] tcp_rx_data,
    input  wire       tcp_rx_valid,
    output wire       tcp_rx_ready,
    output wire [7:0] tcp_tx_data,
    output wire       tcp_tx_valid,
    input  wire       tcp_tx_ready,
    input  wire       tcp_session_up,

    output wire [7:0] system_rx_data,
    output wire       system_rx_valid,
    input  wire       system_rx_ready,
    input  wire [7:0] system_tx_data,
    input  wire       system_tx_valid,
    output wire       system_tx_ready,
    output wire       system_session_up,
    input  wire       system_tx_idle,

    input  wire       context_release_request,
    output wire       context_active,
    output wire       context_is_tcp,
    output reg        context_release_pending
);
    localparam [1:0]
        CTX_NONE = 2'd0,
        CTX_UART = 2'd1,
        CTX_TCP  = 2'd2;

    reg [1:0] context = CTX_NONE;
    reg [1:0] last_context = CTX_NONE;

    wire uart_pending = uart_rx_valid;
    wire tcp_pending  = tcp_session_up && tcp_rx_valid;
    wire no_context   = (context == CTX_NONE);
    wire uart_context = (context == CTX_UART);
    wire tcp_context  = (context == CTX_TCP);
    wire release_hold = context_release_pending || context_release_request;

    assign context_active = !no_context;
    assign context_is_tcp = tcp_context;

    assign system_rx_data = uart_context ? uart_rx_data :
                            tcp_context  ? tcp_rx_data  : 8'h00;
    assign system_rx_valid = !release_hold &&
                             (uart_context ? uart_rx_valid :
                              tcp_context  ? tcp_rx_valid  : 1'b0);

    // Once a command boundary is requested, do not admit any more bytes from
    // the old owner while response+prompt TX is still draining.  The peer
    // backend keeps its own pending bytes until it is selected after release.
    assign uart_rx_ready = !release_hold && uart_context && system_rx_ready;
    assign tcp_rx_ready  = !release_hold && tcp_context && system_rx_ready;

    assign uart_tx_data = system_tx_data;
    assign tcp_tx_data  = system_tx_data;

    // Atomic context-free fanout.  A plain ready AND is not sufficient because
    // the faster sink could otherwise accept the same held byte repeatedly while
    // the slower sink is backpressured.  These two flags remember per-byte
    // acceptance until every required sink has accepted exactly once.
    reg noctx_uart_done = 1'b0;
    reg noctx_tcp_done  = 1'b0;

    wire noctx_uart_valid = no_context && system_tx_valid && !noctx_uart_done;
    wire noctx_tcp_valid  = no_context && system_tx_valid && tcp_session_up &&
                            !noctx_tcp_done;
    wire noctx_uart_complete = noctx_uart_done || uart_tx_ready;
    wire noctx_tcp_complete  = noctx_tcp_done || !tcp_session_up || tcp_tx_ready;

    // Once input selects a context, all output is strictly affine to it.
    assign uart_tx_valid = uart_context ? system_tx_valid : noctx_uart_valid;
    assign tcp_tx_valid  = tcp_context  ? system_tx_valid : noctx_tcp_valid;

    assign system_tx_ready = uart_context ? uart_tx_ready :
                             tcp_context  ? tcp_tx_ready  :
                             (noctx_uart_complete && noctx_tcp_complete);

    // UART is physically persistent.  No-context is also logically up so an
    // intentional command-boundary release cannot look like session loss.
    // A selected TCP disconnect still produces the accepted 1->0 recovery edge.
    assign system_session_up = tcp_context ? tcp_session_up : 1'b1;

    always @(posedge clk) begin
        if (rst) begin
            context <= CTX_NONE;
            last_context <= CTX_NONE;
            context_release_pending <= 1'b0;
            noctx_uart_done <= 1'b0;
            noctx_tcp_done <= 1'b0;
        end else begin
            // Track one-shot acceptance of the current context-free TX byte.
            // system_tx_ready means the source advances at this clock edge, so
            // both flags are cleared for the next byte.
            if (!no_context || !system_tx_valid || system_tx_ready) begin
                noctx_uart_done <= 1'b0;
                noctx_tcp_done <= 1'b0;
            end else begin
                if (noctx_uart_valid && uart_tx_ready)
                    noctx_uart_done <= 1'b1;
                if ((noctx_tcp_valid && tcp_tx_ready) || !tcp_session_up)
                    noctx_tcp_done <= 1'b1;
            end

            // Owning TCP loss retains the accepted BREAK-class recovery edge.
            if (tcp_context && !tcp_session_up) begin
                last_context <= CTX_TCP;
                context <= CTX_NONE;
                context_release_pending <= 1'b0;
            end else if (context_release_pending) begin
                if (system_tx_idle) begin
                    if (!no_context)
                        last_context <= context;
                    context <= CTX_NONE;
                    context_release_pending <= 1'b0;
                end
            end else if (context_release_request) begin
                if (no_context) begin
                    context_release_pending <= 1'b0;
                end else if (system_tx_idle) begin
                    last_context <= context;
                    context <= CTX_NONE;
                    context_release_pending <= 1'b0;
                end else begin
                    context_release_pending <= 1'b1;
                end
            end else if (no_context && system_tx_idle) begin
                // Both backends hold their first pending byte until selected.
                if (uart_pending && tcp_pending) begin
                    if (last_context == CTX_UART)
                        context <= CTX_TCP;
                    else
                        context <= CTX_UART;
                end else if (uart_pending) begin
                    context <= CTX_UART;
                end else if (tcp_pending) begin
                    context <= CTX_TCP;
                end
            end
        end
    end
endmodule

`default_nettype wire
