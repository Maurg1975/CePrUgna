`timescale 1ns/1ps
`default_nettype none

// CePrUgna SDRAM physical memory v0.1.0 RC1. GW2AR-18: 8 MiB, x32.
// CPU-side address is a BYTE OFFSET (23 bits). A request stays asserted until
// ack; back-to-back requests do NOT need a low req cycle (e.g. ST32 halves).
// rdata is retained after ack, matching the core's REQ/GET bus convention.
// Only the power-on reset may reset this controller. cancel suppresses an
// abandoned CPU response but DRAINS the accepted transfer and keeps refreshing.
// Clock: exactly 27 MHz. Registered commands/data launch on clk rising edges;
// SDRAM samples on clk falling edges. CAS=2, BL=1, explicit precharge.
module cepr_sdram16 #(
    parameter integer INIT_CYCLES = 6750,    // 250 us at 27 MHz
    parameter integer REFRESH_CYCLES = 324   // 12 us + bounded transaction tail
)(
    input wire clk,
    input wire por_reset,
    input wire cancel,
    input wire req,
    input wire we,
    input wire [22:0] addr,
    input wire [1:0] len,
    input wire [15:0] wdata,
    output wire ack,
    output reg [15:0] rdata,
    output reg ready,
    output wire O_sdram_clk,
    output wire O_sdram_cke,
    output wire O_sdram_cs_n,
    output wire O_sdram_ras_n,
    output wire O_sdram_cas_n,
    output wire O_sdram_wen_n,
    output reg [10:0] O_sdram_addr,
    output reg [1:0] O_sdram_ba,
    output reg [3:0] O_sdram_dqm,
    inout wire [31:0] IO_sdram_dq
);
    localparam [2:0] NOP=3'b111, ACTIVE=3'b011, READ=3'b101,
                     WRITE=3'b100, PRECHARGE=3'b010, REFRESH=3'b001, MODE=3'b000;
    localparam [4:0] INIT=0, INIT_PRE=1, INIT_REF=2, INIT_MODE=3,
                     IDLE=4, ACT=5, COLUMN=6, CAPTURE=7, PRE=8,
                     FINISH=9, RESPONSE=10, WAIT=11;
    reg [4:0] state, after_wait;
    reg [15:0] delay_count;
    reg [15:0] refresh_age;
    reg [3:0] init_refresh_left;
    reg [2:0] command;
    reg dq_drive;
    reg [31:0] dq_out;

    reg [22:0] work_addr;
    reg [15:0] data_latch;
    reg write_latch, word_latch, split_latch, second_part, abandoned;
    wire [1:0] lane = work_addr[1:0];
    wire [31:0] shifted_dq = IO_sdram_dq >> {lane,3'b000};
    wire [3:0] lanes = (word_latch && !split_latch ? 4'b0011 : 4'b0001) << lane;

    assign O_sdram_clk = ~clk;
    assign O_sdram_cke = 1'b1;
    assign O_sdram_cs_n = 1'b0;
    assign {O_sdram_ras_n,O_sdram_cas_n,O_sdram_wen_n} = command;
    assign IO_sdram_dq = dq_drive ? dq_out : 32'bz;
    assign ack = (state == RESPONSE) && req && !cancel && !abandoned;

    always @(posedge clk) begin
        if (por_reset) begin
            state <= INIT;
            after_wait <= IDLE;
            delay_count <= INIT_CYCLES - 1;
            refresh_age <= 0;
            init_refresh_left <= 8;
            command <= NOP;
            O_sdram_addr <= 0;
            O_sdram_ba <= 0;
            O_sdram_dqm <= 0;
            dq_drive <= 0;
            dq_out <= 0;
            ready <= 0;
            rdata <= 0;
            work_addr <= 0;
            data_latch <= 0;
            write_latch <= 0;
            word_latch <= 0;
            split_latch <= 0;
            second_part <= 0;
            abandoned <= 0;
        end else begin
            command <= NOP;
            dq_drive <= 0;
            // DQM stays zero except on a WRITE. READ masking has a 2-cycle
            // latency, so never mask DQ while waiting for a read response.
            O_sdram_dqm <= 0;
            if (ready && refresh_age < REFRESH_CYCLES)
                refresh_age <= refresh_age + 1'b1;
            if (cancel) abandoned <= 1'b1;

            case (state)
                INIT: begin
                    if (delay_count != 0) delay_count <= delay_count - 1'b1;
                    else state <= INIT_PRE;
                end
                INIT_PRE: begin
                    command <= PRECHARGE;
                    O_sdram_addr <= 11'h400; // all banks
                    delay_count <= 1;        // tRP: 2 complete clocks
                    after_wait <= INIT_REF;
                    state <= WAIT;
                end
                INIT_REF: begin
                    command <= REFRESH;
                    init_refresh_left <= init_refresh_left - 1'b1;
                    delay_count <= 2;        // tRFC: 3 clocks = 111 ns
                    after_wait <= (init_refresh_left == 1) ? INIT_MODE : INIT_REF;
                    state <= WAIT;
                end
                INIT_MODE: begin
                    command <= MODE;
                    O_sdram_addr <= 11'h020; // sequential, BL=1, CL=2
                    O_sdram_ba <= 0;
                    delay_count <= 1;        // tMRD: 2 clocks
                    after_wait <= IDLE;
                    state <= WAIT;
                end
                IDLE: begin
                    ready <= 1;
                    if (refresh_age >= REFRESH_CYCLES) begin
                        command <= REFRESH;  // all banks already precharged
                        refresh_age <= 0;
                        delay_count <= 2;
                        after_wait <= IDLE;
                        state <= WAIT;
                    end else if (req && !cancel) begin
                        work_addr <= addr;
                        data_latch <= wdata;
                        write_latch <= we;
                        // No wrap at the end of SDRAM: a 16-bit access at the
                        // last byte touches only that byte; missing high byte=0.
                        word_latch <= (len >= 2) && (addr != 23'h7fffff);
                        split_latch <= (len >= 2) && (addr[1:0] == 3)
                                       && (addr != 23'h7fffff);
                        second_part <= 0;
                        abandoned <= 0;
                        rdata <= 0;
                        state <= (len == 0) ? RESPONSE : ACT;
                    end
                end
                ACT: begin
                    command <= ACTIVE;
                    O_sdram_ba <= work_addr[22:21];
                    O_sdram_addr <= work_addr[20:10];
                    delay_count <= 1;        // tRCD: >=2 clocks
                    after_wait <= COLUMN;
                    state <= WAIT;
                end
                COLUMN: begin
                    O_sdram_addr <= {3'b000,work_addr[9:2]}; // no auto-precharge
                    if (write_latch) begin
                        command <= WRITE;
                        dq_drive <= 1;
                        dq_out <= {16'b0,data_latch} << {lane,3'b000};
                        O_sdram_dqm <= ~lanes;
                        delay_count <= 1;    // >=2 clocks before PRECHARGE
                        after_wait <= PRE;
                        state <= WAIT;
                    end else begin
                        command <= READ;
                        // READ sampled at n+0.5; CAS2 data at n+2.5+tAC.
                        // CAPTURE at n+3 gives half a clock for tAC + routing.
                        delay_count <= 1;
                        after_wait <= CAPTURE;
                        state <= WAIT;
                    end
                end
                CAPTURE: begin
                    if (second_part) rdata[15:8] <= shifted_dq[7:0];
                    else if (word_latch && !split_latch) rdata <= shifted_dq[15:0];
                    else rdata <= {8'b0,shifted_dq[7:0]};
                    state <= PRE;
                end
                PRE: begin
                    command <= PRECHARGE;
                    O_sdram_addr <= 11'h400;
                    delay_count <= 1;
                    after_wait <= FINISH;
                    state <= WAIT;
                end
                FINISH: begin
                    if (split_latch && !second_part) begin
                        work_addr <= work_addr + 1'b1;
                        data_latch <= {8'b0,data_latch[15:8]};
                        second_part <= 1;
                        state <= ACT;
                    end else state <= RESPONSE;
                end
                RESPONSE: begin
                    // Even if req remains high, this response completes only
                    // the latched request. IDLE accepts the next bus transaction.
                    state <= IDLE;
                end
                WAIT: begin
                    if (delay_count != 0) delay_count <= delay_count - 1'b1;
                    else state <= after_wait;
                end
                default: state <= INIT;
            endcase
        end
    end
endmodule

`default_nettype wire
