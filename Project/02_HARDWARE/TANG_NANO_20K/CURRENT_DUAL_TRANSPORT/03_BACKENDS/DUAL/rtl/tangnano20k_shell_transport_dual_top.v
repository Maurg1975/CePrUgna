`timescale 1ns/1ps
`default_nettype none

// CePrUgna Dual Transport Runtime v0.2.0 RC2
// Tang Nano 20K: UART and optimized TCP/W5500 coexist in one bitstream.
// Raw Shell commands are context-scoped; LINKTERM keeps its context until CLOSE.
module tangnano20k_shell_transport_dual_top(
    input  wire Clock,
    input  wire KEY_S2,

    input  wire UART_RX,
    output wire UART_TX,

    input  wire W5500_MISO,
    output wire W5500_SCLK,
    output wire W5500_MOSI,
    output wire W5500_SCS_N,
    output wire W5500_RST_N,


    // Exact Gowin SiP port names: connected internally in GW2AR-18 QN88.
    output wire O_sdram_clk,
    output wire O_sdram_cke,
    output wire O_sdram_cs_n,
    output wire O_sdram_ras_n,
    output wire O_sdram_cas_n,
    output wire O_sdram_wen_n,
    output wire [10:0] O_sdram_addr,
    output wire [1:0] O_sdram_ba,
    output wire [3:0] O_sdram_dqm,
    inout wire [31:0] IO_sdram_dq,

    output wire LED0
);
    wire backend_rst;
    button_reset_sync #(.STRETCH_BITS(18)) BACKEND_RESET(
        .clk(Clock), .key_s2(KEY_S2), .reset_out(backend_rst)
    );

    wire [7:0] uart_rx_data;
    wire       uart_rx_valid;
    wire       uart_rx_ready;
    wire [7:0] uart_tx_data;
    wire       uart_tx_valid;
    wire       uart_tx_ready;
    wire       uart_session_up;
    wire       uart_overflow;

    cepr_uart_stream_adapter #(.FIFO_DEPTH(512)) UART_BACKEND(
        .clk(Clock), .rst(backend_rst),
        .uart_rx_pin(UART_RX), .uart_tx_pin(UART_TX),
        .stream_rx_data(uart_rx_data), .stream_rx_valid(uart_rx_valid),
        .stream_rx_ready(uart_rx_ready),
        .stream_tx_data(uart_tx_data), .stream_tx_valid(uart_tx_valid),
        .stream_tx_ready(uart_tx_ready),
        .session_up(uart_session_up), .overflow(uart_overflow)
    );

    wire [7:0] tcp_rx_data;
    wire       tcp_rx_valid;
    wire       tcp_rx_ready;
    wire [7:0] tcp_tx_data;
    wire       tcp_tx_valid;
    wire       tcp_tx_ready;
    wire       tcp_session_up;
    wire       tcp_healthy;

    cepr_w5500_tcp_stream_adapter #(
        .MAX_BURST(265),
        .MAX_RX_BURST(240)
    ) TCP_BACKEND(
        .clk(Clock), .rst(backend_rst),
        .w5500_miso(W5500_MISO),
        .w5500_sclk(W5500_SCLK),
        .w5500_mosi(W5500_MOSI),
        .w5500_scs_n(W5500_SCS_N),
        .w5500_rst_n(W5500_RST_N),
        .stream_rx_data(tcp_rx_data), .stream_rx_valid(tcp_rx_valid),
        .stream_rx_ready(tcp_rx_ready),
        .stream_tx_data(tcp_tx_data), .stream_tx_valid(tcp_tx_valid),
        .stream_tx_ready(tcp_tx_ready),
        .session_up(tcp_session_up), .healthy(tcp_healthy)
    );

    wire [7:0] sys_rx_data;
    wire       sys_rx_valid;
    wire       sys_rx_ready;
    wire [7:0] sys_tx_data;
    wire       sys_tx_valid;
    wire       sys_tx_ready;
    wire       sys_session_up;
    wire       sys_tx_idle;

    wire context_release_request;
    wire context_active;
    wire context_is_tcp;
    wire context_release_pending;

    cepr_dual_context_router TRANSPORT_ROUTER(
        .clk(Clock), .rst(backend_rst),

        .uart_rx_data(uart_rx_data), .uart_rx_valid(uart_rx_valid),
        .uart_rx_ready(uart_rx_ready),
        .uart_tx_data(uart_tx_data), .uart_tx_valid(uart_tx_valid),
        .uart_tx_ready(uart_tx_ready),

        .tcp_rx_data(tcp_rx_data), .tcp_rx_valid(tcp_rx_valid),
        .tcp_rx_ready(tcp_rx_ready),
        .tcp_tx_data(tcp_tx_data), .tcp_tx_valid(tcp_tx_valid),
        .tcp_tx_ready(tcp_tx_ready), .tcp_session_up(tcp_session_up),

        .system_rx_data(sys_rx_data), .system_rx_valid(sys_rx_valid),
        .system_rx_ready(sys_rx_ready),
        .system_tx_data(sys_tx_data), .system_tx_valid(sys_tx_valid),
        .system_tx_ready(sys_tx_ready), .system_session_up(sys_session_up),
        .system_tx_idle(sys_tx_idle),

        .context_release_request(context_release_request),
        .context_active(context_active),
        .context_is_tcp(context_is_tcp),
        .context_release_pending(context_release_pending)
    );

    wire system_led;
    wire mmio_overrun;

    cpu16_r4a32_transport_system_ctx SYSTEM(
        .Clock(Clock), .KEY_S2(KEY_S2),
        .O_sdram_clk(O_sdram_clk), .O_sdram_cke(O_sdram_cke),
        .O_sdram_cs_n(O_sdram_cs_n), .O_sdram_ras_n(O_sdram_ras_n),
        .O_sdram_cas_n(O_sdram_cas_n), .O_sdram_wen_n(O_sdram_wen_n),
        .O_sdram_addr(O_sdram_addr), .O_sdram_ba(O_sdram_ba),
        .O_sdram_dqm(O_sdram_dqm), .IO_sdram_dq(IO_sdram_dq),

        .stream_rx_data(sys_rx_data), .stream_rx_valid(sys_rx_valid),
        .stream_rx_ready(sys_rx_ready),
        .stream_tx_data(sys_tx_data), .stream_tx_valid(sys_tx_valid),
        .stream_tx_ready(sys_tx_ready),
        .stream_session_up(sys_session_up),
        .context_active(context_active), .context_is_tcp(context_is_tcp),
        .context_release_request(context_release_request),
        .stream_tx_idle(sys_tx_idle),
        .LED0(system_led), .mmio_rx_overrun(mmio_overrun)
    );

    // Preserve accepted active-low CPU-running indication.  Network health only
    // gates the LED while TCP is the selected context; UART remains independent.
    assign LED0 = system_led | (context_is_tcp && !tcp_healthy);

    wire unused_diag = uart_session_up ^ uart_overflow ^ mmio_overrun ^
                       context_release_pending;
endmodule

`default_nettype wire
