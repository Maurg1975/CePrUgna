`timescale 1ns/1ps
`default_nettype none
// SPDX-License-Identifier: CERN-OHL-P-2.0
// 2026-12-29: UART-only wiring derived from tangnano20k_shell_transport_dual_top.
module tangnano20k_uart_top(
    input wire Clock, KEY_S2, UART_RX,
    output wire UART_TX, LED0,
    output wire O_sdram_clk, O_sdram_cke, O_sdram_cs_n,
    output wire O_sdram_ras_n, O_sdram_cas_n, O_sdram_wen_n,
    output wire [10:0] O_sdram_addr,
    output wire [1:0] O_sdram_ba,
    output wire [3:0] O_sdram_dqm,
    inout wire [31:0] IO_sdram_dq
);
    wire rst, uart_overflow, mmio_overrun;
    wire [7:0] uart_rx, uart_tx, sys_rx, sys_tx;
    wire uart_rx_valid, uart_rx_ready, uart_tx_valid, uart_tx_ready;
    wire sys_rx_valid, sys_rx_ready, sys_tx_valid, sys_tx_ready;
    wire session_up, tx_idle, release_request, context_active;

    button_reset_sync #(.STRETCH_BITS(18)) BACKEND_RESET(
        .clk(Clock), .key_s2(KEY_S2), .reset_out(rst)
    );
    cepr_uart_stream_adapter UART_BACKEND(
        .clk(Clock), .rst(rst), .uart_rx_pin(UART_RX), .uart_tx_pin(UART_TX),
        .stream_rx_data(uart_rx), .stream_rx_valid(uart_rx_valid),
        .stream_rx_ready(uart_rx_ready), .stream_tx_data(uart_tx),
        .stream_tx_valid(uart_tx_valid), .stream_tx_ready(uart_tx_ready),
        .overflow(uart_overflow)
    );

    // Keep the Shell's command-boundary handshake and MMIO status bits.
    // The second input is permanently idle. No network controller is instantiated.
    cepr_dual_context_router TRANSPORT_ROUTER(
        .clk(Clock), .rst(rst),
        .uart_rx_data(uart_rx), .uart_rx_valid(uart_rx_valid), .uart_rx_ready(uart_rx_ready),
        .uart_tx_data(uart_tx), .uart_tx_valid(uart_tx_valid), .uart_tx_ready(uart_tx_ready),
        .tcp_rx_data(8'd0), .tcp_rx_valid(1'b0), .tcp_tx_ready(1'b0), .tcp_session_up(1'b0),
        .system_rx_data(sys_rx), .system_rx_valid(sys_rx_valid), .system_rx_ready(sys_rx_ready),
        .system_tx_data(sys_tx), .system_tx_valid(sys_tx_valid), .system_tx_ready(sys_tx_ready),
        .system_session_up(session_up), .system_tx_idle(tx_idle),
        .context_active(context_active), .context_release_request(release_request)
    );

    cpu16_r4a32_transport_system_ctx SYSTEM(
        .Clock(Clock), .KEY_S2(KEY_S2),
        .O_sdram_clk(O_sdram_clk), .O_sdram_cke(O_sdram_cke),
        .O_sdram_cs_n(O_sdram_cs_n), .O_sdram_ras_n(O_sdram_ras_n),
        .O_sdram_cas_n(O_sdram_cas_n), .O_sdram_wen_n(O_sdram_wen_n),
        .O_sdram_addr(O_sdram_addr), .O_sdram_ba(O_sdram_ba),
        .O_sdram_dqm(O_sdram_dqm), .IO_sdram_dq(IO_sdram_dq),
        .stream_rx_data(sys_rx), .stream_rx_valid(sys_rx_valid), .stream_rx_ready(sys_rx_ready),
        .stream_tx_data(sys_tx), .stream_tx_valid(sys_tx_valid), .stream_tx_ready(sys_tx_ready),
        .stream_session_up(session_up), .stream_tx_idle(tx_idle),
        .context_active(context_active), .context_is_tcp(1'b0),
        .context_release_request(release_request),
        .LED0(LED0), .mmio_rx_overrun(mmio_overrun)
    );
endmodule
`default_nettype wire
