`timescale 1ns/1ps
`default_nettype none

// CePrUgna SDRAM physical-memory platform v0.1.0 RC1.
// Based on Complete Suite v2.0.0 STABLE CLEAN (including local 1-us timer).
// Adds 0x01000000..0x017fffff to the physical bus. CPU ISA is unchanged.
// 2026-12-29: split cross-region words before narrowing physical addresses.
module cpu16_r4a32_transport_system_ctx(
    input  wire        Clock,
    input  wire        KEY_S2,

    input  wire [7:0]  stream_rx_data,
    input  wire        stream_rx_valid,
    output wire        stream_rx_ready,

    output wire [7:0]  stream_tx_data,
    output wire        stream_tx_valid,
    input  wire        stream_tx_ready,

    input  wire        stream_session_up,

    input  wire        context_active,
    input  wire        context_is_tcp,
    output wire        context_release_request,
    output wire        stream_tx_idle,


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

    output wire        LED0,
    output wire        mmio_rx_overrun
);
    reg [9:0] por_count = 10'd0;
    reg       por_done  = 1'b0;
    always @(posedge Clock) begin
        if (!por_done) begin
            if (por_count == 10'd1023)
                por_done <= 1'b1;
            else
                por_count <= por_count + 10'd1;
        end
    end

    wire button_reset;
    button_reset_sync #(.STRETCH_BITS(18)) S2_RESET(
        .clk(Clock), .key_s2(KEY_S2), .reset_out(button_reset)
    );

    // Transport BREAK is a short CPU/peripheral reset distinct from POR/S2.
    // The cause latch deliberately survives that short reset so the byte-identical
    // resident firmware can validate BRK1 and jump to the accepted OS BREAK vector.
    wire hard_reset = !por_done || button_reset;
    wire transport_break_request;
    wire transport_break_clear;

    // Session-loss recovery
    // ---------------------
    // A physical STREAM session is allowed to disappear independently of the
    // CPU.  Continuing from an arbitrary raw/LINK parser state after reconnect
    // would be ambiguous, so an established 1->0 session transition is promoted
    // to the already accepted BREAK recovery path.
    //
    // Initial LISTEN/no-client state is NOT a loss: session_seen is armed only
    // after the first established session.  Hard reset/S2 disarms it so backend
    // reset cannot create a false recovery event.
    reg stream_session_up_d = 1'b0;
    reg session_seen = 1'b0;

    wire session_loss_recovery_request =
        session_seen && stream_session_up_d && !stream_session_up;

    reg  [6:0] break_reset_count = 7'd0;
    reg        break_cause = 1'b0;
    wire break_reset_active = (break_reset_count != 0);
    wire sdram_ready;
    wire cpu_rst = hard_reset || break_reset_active || !sdram_ready;
    wire cpu_ce  = !cpu_rst;

    always @(posedge Clock) begin
        if (hard_reset) begin
            stream_session_up_d <= 1'b0;
            session_seen <= 1'b0;
        end else begin
            stream_session_up_d <= stream_session_up;
            if (stream_session_up)
                session_seen <= 1'b1;
        end
    end

    always @(posedge Clock) begin
        if (hard_reset) begin
            break_reset_count <= 7'd0;
            break_cause <= 1'b0;
        end else begin
            if (transport_break_request || session_loss_recovery_request) begin
                break_reset_count <= 7'd64;
                break_cause <= 1'b1;
            end else if (break_reset_count != 0) begin
                break_reset_count <= break_reset_count - 7'd1;
            end

            if (transport_break_clear)
                break_cause <= 1'b0;
        end
    end

    wire        cpu_mem_req;
    wire        cpu_mem_ack;
    wire        cpu_mem_we;
    wire [31:0] cpu_mem_addr;
    wire [1:0]  cpu_mem_len;
    wire [15:0] cpu_mem_wdata;
    wire [15:0] cpu_mem_rdata;

    wire        cpu_fault_ill;
    wire [31:0] cpu_fault_addr;
    wire        cpu_irq_ack;
    wire        cpu_trap_active;
    wire [7:0]  cpu_trap_cause;
    wire [31:0] cpu_trap_epc;
    wire        cpu_trap_enter;
    wire        cpu_fault_lock;
    wire [31:0] cpu_pc;

    // Split only words which would lose or alias a byte in the local
    // address decoder. SDRAM and MMIO already clip their last byte.
    // The core holds its request until the final byte is acknowledged.
    wire split_word = (cpu_mem_len == 2'd2) && (
        (cpu_mem_addr == 32'h0000_EFFF) || // ROM -> workspace
        (cpu_mem_addr == 32'h0000_FFFF) || // workspace -> application
        (cpu_mem_addr == 32'h0001_FFFF) || // application -> unmapped
        (cpu_mem_addr == 32'h00FF_FFFF) || // unmapped -> SDRAM
        (cpu_mem_addr == 32'hFFFF_FEFF) || // unmapped -> stream
        (cpu_mem_addr == 32'hFFFF_FF0F) || // unmapped -> timer
        (cpu_mem_addr == 32'hFFFF_FFFF));  // wrap -> ROM

    reg second_byte;
    reg join_read;
    reg [7:0] low_byte;
    wire [31:0] bus_addr = second_byte ? cpu_mem_addr + 32'd1 : cpu_mem_addr;
    wire [1:0]  bus_len = split_word ? 2'd1 : cpu_mem_len;
    wire [15:0] bus_wdata = second_byte ? {8'd0, cpu_mem_wdata[15:8]} : cpu_mem_wdata;
    wire [15:0] bus_rdata;
    wire bus_ack;

    assign cpu_mem_ack = bus_ack && (!split_word || second_byte);
    assign cpu_mem_rdata = join_read ? {bus_rdata[7:0], low_byte} : bus_rdata;

    // Reads are synchronous. When byte 1 is accepted, the read mux still
    // holds byte 0. Present both bytes together in the core's GET cycle.
    always @(posedge Clock) begin
        if (cpu_rst) begin
            second_byte <= 1'b0;
            join_read <= 1'b0;
            low_byte <= 8'd0;
        end else if (cpu_mem_req && bus_ack) begin
            second_byte <= split_word && !second_byte;
            join_read <= second_byte && !cpu_mem_we;
            if (second_byte && !cpu_mem_we)
                low_byte <= bus_rdata[7:0];
        end
    end

    wire sdram_hit = (bus_addr[31:23] == 9'h002);
    wire sdram_ack;
    wire [15:0] sdram_rdata;
    assign bus_ack = cpu_ce && (sdram_hit ? sdram_ack : 1'b1);

    cepr_sdram16 SDRAM(
        .clk(Clock), .por_reset(!por_done),
        .cancel(hard_reset || break_reset_active),
        .req(cpu_mem_req && sdram_hit), .we(cpu_mem_we),
        .addr(bus_addr[22:0]), .len(bus_len), .wdata(bus_wdata),
        .ack(sdram_ack), .rdata(sdram_rdata), .ready(sdram_ready),

        .O_sdram_clk(O_sdram_clk), .O_sdram_cke(O_sdram_cke),
        .O_sdram_cs_n(O_sdram_cs_n), .O_sdram_ras_n(O_sdram_ras_n),
        .O_sdram_cas_n(O_sdram_cas_n), .O_sdram_wen_n(O_sdram_wen_n),
        .O_sdram_addr(O_sdram_addr), .O_sdram_ba(O_sdram_ba),
        .O_sdram_dqm(O_sdram_dqm), .IO_sdram_dq(IO_sdram_dq)
    );

    // -------------------------------------------------------------------------
    // Legacy byte-stream MMIO at FFFFFF00..FFFFFF05, now transport-backed.
    // -------------------------------------------------------------------------
    wire stream_mmio_hit;
    wire stream_mmio_req;
    wire [15:0] stream_mmio_rdata;
    wire mmio_rx_ready;
    wire mmio_tx_ready;

    assign stream_mmio_req = cpu_mem_req && stream_mmio_hit;

    mmio_stream16_a32_ctx #(
        .BASE_ADDR(32'hFFFF_FF00),
        .FIFO_DEPTH(512),
        .PTR_W(9),
        .MAX_BATCH(240),
        .TX_GATHER_CLKS(128)
    ) STREAM_MMIO(
        .clk(Clock), .rst(cpu_rst),
        .req(stream_mmio_req), .ack(bus_ack),
        .addr(bus_addr), .len(bus_len),
        .we(cpu_mem_we), .wdata(bus_wdata),
        .hit(stream_mmio_hit), .rdata(stream_mmio_rdata),

        .session_up(stream_session_up),

        .stream_rx_data(stream_rx_data),
        .stream_rx_valid(stream_rx_valid),
        .stream_rx_ready(stream_rx_ready),

        .stream_tx_data(stream_tx_data),
        .stream_tx_valid(stream_tx_valid),
        .stream_tx_ready(stream_tx_ready),

        .rx_ready(mmio_rx_ready),
        .tx_ready(mmio_tx_ready),
        .tx_idle(stream_tx_idle),
        .rx_overrun(mmio_rx_overrun),
        .context_active(context_active),
        .context_is_tcp(context_is_tcp),
        .context_release_request(context_release_request),
        .break_cause(break_cause),
        .break_request(transport_break_request),
        .break_clear(transport_break_clear)
    );

    // -------------------------------------------------------------------------
    // Reference timer, unchanged.
    // -------------------------------------------------------------------------
    wire        timer_hit;
    wire        timer_req;
    wire [15:0] timer_rdata;
    wire        timer_irq;
    wire [31:0] timer_count;
    wire [31:0] timer_compare;
    wire        timer_pending;
    wire        timer_irq_enable;

    assign timer_req = cpu_mem_req && timer_hit;

    mmio_timer32_a32 #(.BASE_ADDR(32'hFFFF_FF10), .TICK_DIV(27)) TIMER(
        .clk(Clock), .rst(cpu_rst),
        .req(timer_req), .ack(bus_ack),
        .addr(bus_addr), .len(bus_len),
        .we(cpu_mem_we), .wdata(bus_wdata),
        .hit(timer_hit), .rdata(timer_rdata), .irq(timer_irq),
        .count(timer_count), .compare(timer_compare),
        .pending(timer_pending), .irq_enable(timer_irq_enable)
    );

    cpu16_r4a32_isa3_core CORE(
        .clk(Clock), .ce(cpu_ce), .rst(cpu_rst), .irq(timer_irq),
        .mem_req(cpu_mem_req), .mem_ack(cpu_mem_ack),
        .mem_addr(cpu_mem_addr), .mem_len(cpu_mem_len),
        .mem_we(cpu_mem_we), .mem_wdata(cpu_mem_wdata),
        .mem_rdata(cpu_mem_rdata),
        .fault_ill(cpu_fault_ill), .fault_addr(cpu_fault_addr),
        .irq_ack(cpu_irq_ack), .trap_active(cpu_trap_active),
        .trap_cause(cpu_trap_cause), .trap_epc(cpu_trap_epc),
        .trap_enter(cpu_trap_enter), .fault_lock(cpu_fault_lock),
        .debug_pc(cpu_pc), .debug_retire(), .debug_retired_opcode(),
        .debug_r0(), .debug_r1(), .debug_r2(), .debug_r3(),
        .debug_a0(), .debug_a1(), .debug_a2(), .debug_a3()
    );

    // -------------------------------------------------------------------------
    // BRAM/ROM windows. Each accepted read returns data on the next cycle.
    // -------------------------------------------------------------------------
    wire low64k_hit      = (bus_addr[31:16] == 16'h0000);
    wire fw_scratch_hit  = low64k_hit && (bus_addr[15:12] == 4'hF);
    wire fw_rom_hit      = low64k_hit && !fw_scratch_hit;
    wire app_ram_hit     = (bus_addr[31:16] == 16'h0001);

    wire [15:0] fw_rom_rdata;
    wire fw_rom_ce = cpu_mem_req && fw_rom_hit && !cpu_mem_we;
    firmware_rom64k FW_ROM(
        .clk(Clock), .ce(fw_rom_ce), .addr(bus_addr[15:0]),
        .len(bus_len), .rdata(fw_rom_rdata)
    );

    wire        fw_ws_cpu_ce = cpu_mem_req && fw_scratch_hit;
    wire        fw_ws_ce     = !por_done ? 1'b1 : fw_ws_cpu_ce;
    wire        fw_ws_we     = !por_done ? 1'b1 : cpu_mem_we;
    wire [11:0] fw_ws_addr   = !por_done ? 12'h004 : bus_addr[11:0];
    wire [1:0]  fw_ws_len    = !por_done ? 2'd2 : bus_len;
    wire [15:0] fw_ws_wdata  = !por_done ? 16'h0000 : bus_wdata;
    wire [15:0] fw_ws_rdata;

    safe16_mem4k FW_WORKSPACE(
        .clk(Clock), .ce(fw_ws_ce), .addr(fw_ws_addr), .len(fw_ws_len),
        .we(fw_ws_we), .wdata(fw_ws_wdata), .rdata(fw_ws_rdata)
    );

    wire        app_ram_ce = cpu_mem_req && app_ram_hit;
    wire [15:0] app_ram_rdata;
    safe16_mem64k APP_RAM(
        .clk(Clock), .ce(app_ram_ce), .addr(bus_addr[15:0]),
        .len(bus_len), .we(cpu_mem_we), .wdata(bus_wdata),
        .rdata(app_ram_rdata)
    );

    reg read_from_stream = 1'b0;
    reg read_from_timer  = 1'b0;
    reg read_from_fw_rom = 1'b0;
    reg read_from_fw_ws  = 1'b0;
    reg read_from_app    = 1'b0;
    reg read_from_sdram  = 1'b0;

    always @(posedge Clock) begin
        if (cpu_rst) begin
            read_from_stream <= 1'b0;
            read_from_timer  <= 1'b0;
            read_from_fw_rom <= 1'b0;
            read_from_fw_ws  <= 1'b0;
            read_from_app    <= 1'b0;
            read_from_sdram  <= 1'b0;
        end else if (cpu_mem_req && bus_ack && !cpu_mem_we) begin
            read_from_sdram  <= sdram_hit;
            read_from_stream <= stream_mmio_hit;
            read_from_timer  <= timer_hit;
            read_from_fw_rom <= fw_rom_hit && !stream_mmio_hit && !timer_hit;
            read_from_fw_ws  <= fw_scratch_hit && !stream_mmio_hit && !timer_hit;
            read_from_app    <= app_ram_hit && !stream_mmio_hit && !timer_hit;
        end
    end

    assign bus_rdata = read_from_stream ? stream_mmio_rdata :
                       read_from_timer  ? timer_rdata :
                       read_from_fw_rom ? fw_rom_rdata :
                       read_from_fw_ws  ? fw_ws_rdata :
                       read_from_app    ? app_ram_rdata :
                       read_from_sdram  ? sdram_rdata : 16'h0000;

    // Reference LED convention: active-low board LED is on while CPU runs.
    assign LED0 = cpu_rst;

    wire unused_status = ^{
        cpu_fault_ill,cpu_fault_addr,cpu_irq_ack,cpu_trap_active,
        cpu_trap_cause,cpu_trap_epc,cpu_trap_enter,cpu_fault_lock,cpu_pc,
        timer_count,timer_compare,timer_pending,timer_irq_enable,
        mmio_rx_ready,mmio_tx_ready,transport_break_request,transport_break_clear,break_cause,break_reset_active,stream_session_up_d,session_seen,session_loss_recovery_request
    };
endmodule

`default_nettype wire
