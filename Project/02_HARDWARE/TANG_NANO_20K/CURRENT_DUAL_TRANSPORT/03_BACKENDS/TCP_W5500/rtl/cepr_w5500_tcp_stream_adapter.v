`timescale 1ns/1ps
`default_nettype none

// CePrUgna W5500 RX Burst Optimization v0.1.0 RC1
// TCP/W5500 ordered-byte-stream adapter.
// RX optimization: consume up to MAX_RX_BURST bytes per stable RX_RSR/RX_RD
// observation, then commit RX_RD and RECV once. SPI timing is unchanged.
//
// IMPORTANT: this module does NOT parse LINK.  It only exposes the established
// TCP connection as the same ready/valid byte-stream contract used by RC1 UART.
// LINK framing, validation and echo behavior remain entirely in the byte-identical
// cepr_link_stream_echo_core.v common core.
module cepr_w5500_tcp_stream_adapter #(
    parameter integer MAX_BURST = 265,
    parameter integer MAX_RX_BURST = 240
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        w5500_miso,
    output wire        w5500_sclk,
    output wire        w5500_mosi,
    output wire        w5500_scs_n,
    output reg         w5500_rst_n = 1'b0,

    output reg  [7:0]  stream_rx_data = 8'd0,
    output reg         stream_rx_valid = 1'b0,
    input  wire        stream_rx_ready,

    input  wire [7:0]  stream_tx_data,
    input  wire        stream_tx_valid,
    output wire        stream_tx_ready,

    output reg         session_up = 1'b0,
    output wire        healthy
);
    localparam integer RESET_LOW_CYCLES  = 54000; // 2 ms @ 27 MHz
    localparam integer RESET_WAIT_CYCLES = 54000; // 2 ms
    localparam integer POLL_WAIT_CYCLES  = 27000; // 1 ms
    localparam [5:0] CFG_LAST = 6'd18;

    localparam [7:0] CREG_RD  = 8'h00;
    localparam [7:0] CREG_WR  = 8'h04;
    localparam [7:0] S0REG_RD = 8'h08;
    localparam [7:0] S0REG_WR = 8'h0C;
    localparam [7:0] S0TX_WR  = 8'h14;
    localparam [7:0] S0RX_RD  = 8'h18;

    localparam [15:0] S0_MR      = 16'h0000;
    localparam [15:0] S0_CR      = 16'h0001;
    localparam [15:0] S0_IR      = 16'h0002;
    localparam [15:0] S0_SR      = 16'h0003;
    localparam [15:0] S0_PORT0   = 16'h0004;
    localparam [15:0] S0_PORT1   = 16'h0005;
    localparam [15:0] S0_RXBUF   = 16'h001E;
    localparam [15:0] S0_TXBUF   = 16'h001F;
    localparam [15:0] S0_TX_FSR0 = 16'h0020;
    localparam [15:0] S0_TX_FSR1 = 16'h0021;
    localparam [15:0] S0_TX_WR0  = 16'h0024;
    localparam [15:0] S0_TX_WR1  = 16'h0025;
    localparam [15:0] S0_RX_RSR0 = 16'h0026;
    localparam [15:0] S0_RX_RSR1 = 16'h0027;
    localparam [15:0] S0_RX_RD0  = 16'h0028;
    localparam [15:0] S0_RX_RD1  = 16'h0029;

    localparam [7:0] CMD_OPEN   = 8'h01;
    localparam [7:0] CMD_LISTEN = 8'h02;
    localparam [7:0] CMD_CLOSE  = 8'h10;
    localparam [7:0] CMD_SEND   = 8'h20;
    localparam [7:0] CMD_RECV   = 8'h40;

    localparam [7:0] SOCK_CLOSED      = 8'h00;
    localparam [7:0] SOCK_INIT        = 8'h13;
    localparam [7:0] SOCK_LISTEN      = 8'h14;
    localparam [7:0] SOCK_SYNRECV     = 8'h16;
    localparam [7:0] SOCK_ESTABLISHED = 8'h17;
    localparam [7:0] SOCK_CLOSE_WAIT  = 8'h1C;

    localparam [7:0] SN_IR_SENDOK  = 8'h10;
    localparam [7:0] SN_IR_TIMEOUT = 8'h08;

    localparam [7:0]
        ST_RESET_LOW=0, ST_RESET_WAIT=1,
        ST_CFG_W_L=2, ST_CFG_W_W=3, ST_CFG_W_N=4,
        ST_CFG_R_L=5, ST_CFG_R_W=6, ST_CFG_R_N=7,
        ST_VER_L=8, ST_VER_W=9,
        ST_CLOSE_L=10, ST_CLOSE_W=11, ST_CLOSE_CR_L=12, ST_CLOSE_CR_W=13,
        ST_MR_L=14, ST_MR_W=15, ST_PORT0_L=16, ST_PORT0_W=17,
        ST_PORT1_L=18, ST_PORT1_W=19, ST_RXBUF_L=20, ST_RXBUF_W=21,
        ST_TXBUF_L=22, ST_TXBUF_W=23, ST_OPEN_L=24, ST_OPEN_W=25,
        ST_OPEN_CR_L=26, ST_OPEN_CR_W=27, ST_INIT_SR_L=28, ST_INIT_SR_W=29,
        ST_LISTEN_L=30, ST_LISTEN_W=31, ST_LISTEN_CR_L=32, ST_LISTEN_CR_W=33,
        ST_LISTEN_SR_L=34, ST_LISTEN_SR_W=35,
        ST_WAIT_DELAY=36, ST_WAIT_SR_L=37, ST_WAIT_SR_W=38,
        ST_RUN_DELAY=39, ST_RUN_SR_L=40, ST_RUN_SR_W=41,
        ST_RSR_A_H_L=42, ST_RSR_A_H_W=43, ST_RSR_A_L_L=44, ST_RSR_A_L_W=45,
        ST_RSR_B_H_L=46, ST_RSR_B_H_W=47, ST_RSR_B_L_L=48, ST_RSR_B_L_W=49,
        ST_RSR_CHECK=50, ST_RXRD_H_L=51, ST_RXRD_H_W=52,
        ST_RXRD_L_L=53, ST_RXRD_L_W=54, ST_RXBYTE_L=55, ST_RXBYTE_W=56,
        ST_RX_WAIT=57, ST_RXCOM_H_L=58, ST_RXCOM_H_W=59,
        ST_RXCOM_L_L=60, ST_RXCOM_L_W=61, ST_RECV_L=62, ST_RECV_W=63,
        ST_RECV_CR_L=64, ST_RECV_CR_W=65,
        ST_FSR_H_L=66, ST_FSR_H_W=67, ST_FSR_L_L=68, ST_FSR_L_W=69,
        ST_FSR_CHECK=70, ST_TXWR_H_L=71, ST_TXWR_H_W=72,
        ST_TXWR_L_L=73, ST_TXWR_L_W=74, ST_TXDATA_L=75, ST_TXDATA_W=76,
        ST_TXDATA_NEXT=77, ST_TXNEW_H_L=78, ST_TXNEW_H_W=79,
        ST_TXNEW_L_L=80, ST_TXNEW_L_W=81, ST_CLRIR_L=82, ST_CLRIR_W=83,
        ST_SEND_L=84, ST_SEND_W=85, ST_SEND_CR_L=86, ST_SEND_CR_W=87,
        ST_SEND_WAIT=88, ST_SEND_IR_L=89, ST_SEND_IR_W=90, ST_SEND_IR_CHECK=91,
        ST_SENDOK_L=92, ST_SENDOK_W=93, ST_TIMEOUT_L=94, ST_TIMEOUT_W=95;

    reg spi_start = 1'b0;
    reg [15:0] spi_addr = 16'd0;
    reg [7:0] spi_ctrl = 8'd0;
    reg [7:0] spi_wdata = 8'd0;
    wire [7:0] spi_rdata;
    wire spi_busy, spi_done;

    w5500_spi_byte #(.HALF_DIV(16)) SPI0(
        .clk(clk), .rst(rst), .start(spi_start), .addr(spi_addr), .ctrl(spi_ctrl),
        .tx_data(spi_wdata), .miso(w5500_miso), .sclk(w5500_sclk),
        .mosi(w5500_mosi), .scs_n(w5500_scs_n), .busy(spi_busy),
        .done(spi_done), .rx_data(spi_rdata)
    );

    reg [7:0] state = ST_RESET_LOW;
    reg [31:0] wait_count = 32'd0;
    reg [5:0] cfg_index = 6'd0;
    reg cfg_pass = 1'b1;
    reg [7:0] version_reg = 8'd0;
    reg socket_ready = 1'b0;

    reg [7:0] rsr_a_hi=0, rsr_a_lo=0, rsr_b_hi=0, rsr_b_lo=0;
    reg [7:0] rx_rd_hi=0;
    reg [15:0] rx_cursor=0;
    reg [8:0] rx_burst_remaining=0;

    reg [7:0] tx_buffer [0:MAX_BURST-1];
    reg [8:0] tx_collect_len = 9'd0;
    reg tx_collecting = 1'b0;
    reg tx_pending = 1'b0;
    reg [7:0] fsr_hi=0, fsr_lo=0, tx_wr_hi=0;
    reg [15:0] tx_wr=0, tx_wr_new=0;
    reg [8:0] tx_index=0;
    reg [7:0] send_ir=0;

    assign stream_tx_ready = session_up && !tx_pending && (tx_collect_len < MAX_BURST);
    assign healthy = (version_reg == 8'h04) && cfg_pass && socket_ready;

    function [7:0] cfg_data;
        input [5:0] idx;
        begin
            case (idx)
                6'd0:  cfg_data = 8'h00;
                6'd1:  cfg_data = 8'hC0; 6'd2:cfg_data=8'hA8; 6'd3:cfg_data=8'h01; 6'd4:cfg_data=8'h01;
                6'd5:  cfg_data = 8'hFF; 6'd6:cfg_data=8'hFF; 6'd7:cfg_data=8'hFF; 6'd8:cfg_data=8'h00;
                6'd9:  cfg_data = 8'h02; 6'd10:cfg_data=8'h43; 6'd11:cfg_data=8'h50;
                6'd12: cfg_data = 8'h52; 6'd13:cfg_data=8'h55; 6'd14:cfg_data=8'h01;
                6'd15: cfg_data = 8'hC0; 6'd16:cfg_data=8'hA8; 6'd17:cfg_data=8'h01; 6'd18:cfg_data=8'hFA;
                default: cfg_data = 8'h00;
            endcase
        end
    endfunction

    integer i;
    always @(posedge clk) begin
        if (rst) begin
            state <= ST_RESET_LOW; wait_count <= 0; w5500_rst_n <= 1'b0;
            spi_start <= 0; spi_addr <= 0; spi_ctrl <= 0; spi_wdata <= 0;
            cfg_index <= 0; cfg_pass <= 1'b1; version_reg <= 0; socket_ready <= 0;
            session_up <= 0; stream_rx_data <= 0; stream_rx_valid <= 0;
            rsr_a_hi<=0; rsr_a_lo<=0; rsr_b_hi<=0; rsr_b_lo<=0; rx_rd_hi<=0; rx_cursor<=0;
            rx_burst_remaining<=0;
            tx_collect_len<=0; tx_collecting<=0; tx_pending<=0;
            fsr_hi<=0; fsr_lo<=0; tx_wr_hi<=0; tx_wr<=0; tx_wr_new<=0; tx_index<=0; send_ir<=0;
            for (i=0;i<MAX_BURST;i=i+1) tx_buffer[i] <= 8'd0;
        end else begin
            spi_start <= 1'b0;

            // TX contract capture is independent of SPI scheduling.  The common core
            // produces a contiguous tx_valid burst for one validated LINK frame.
            if (!session_up) begin
                tx_collect_len <= 0; tx_collecting <= 0; tx_pending <= 0;
            end else begin
                if (stream_tx_valid && stream_tx_ready) begin
                    tx_buffer[tx_collect_len] <= stream_tx_data;
                    tx_collect_len <= tx_collect_len + 1'b1;
                    tx_collecting <= 1'b1;
                end
                if (tx_collecting && !stream_tx_valid && !tx_pending) begin
                    tx_collecting <= 1'b0;
                    tx_pending <= 1'b1;
                end
            end

            case (state)
                ST_RESET_LOW: begin
                    w5500_rst_n<=0; socket_ready<=0; session_up<=0; stream_rx_valid<=0;
                    if(wait_count==RESET_LOW_CYCLES-1) begin wait_count<=0; w5500_rst_n<=1; state<=ST_RESET_WAIT; end
                    else wait_count<=wait_count+1'b1;
                end
                ST_RESET_WAIT: begin
                    w5500_rst_n<=1;
                    if(wait_count==RESET_WAIT_CYCLES-1) begin wait_count<=0; cfg_index<=0; cfg_pass<=1; state<=ST_CFG_W_L; end
                    else wait_count<=wait_count+1'b1;
                end
                ST_CFG_W_L: if(!spi_busy) begin spi_addr<={10'd0,cfg_index}; spi_ctrl<=CREG_WR; spi_wdata<=cfg_data(cfg_index); spi_start<=1; state<=ST_CFG_W_W; end
                ST_CFG_W_W: if(spi_done) state<=ST_CFG_W_N;
                ST_CFG_W_N: begin if(cfg_index==CFG_LAST) begin cfg_index<=0; state<=ST_CFG_R_L; end else begin cfg_index<=cfg_index+1'b1; state<=ST_CFG_W_L; end end
                ST_CFG_R_L: if(!spi_busy) begin spi_addr<={10'd0,cfg_index}; spi_ctrl<=CREG_RD; spi_wdata<=0; spi_start<=1; state<=ST_CFG_R_W; end
                ST_CFG_R_W: if(spi_done) begin if(spi_rdata!=cfg_data(cfg_index)) cfg_pass<=0; state<=ST_CFG_R_N; end
                ST_CFG_R_N: begin if(cfg_index==CFG_LAST) state<=ST_VER_L; else begin cfg_index<=cfg_index+1'b1; state<=ST_CFG_R_L; end end
                ST_VER_L: if(!spi_busy) begin spi_addr<=16'h0039; spi_ctrl<=CREG_RD; spi_wdata<=0; spi_start<=1; state<=ST_VER_W; end
                ST_VER_W: if(spi_done) begin version_reg<=spi_rdata; state<=ST_CLOSE_L; end

                ST_CLOSE_L: if(!spi_busy) begin session_up<=0; socket_ready<=0; stream_rx_valid<=0; spi_addr<=S0_CR; spi_ctrl<=S0REG_WR; spi_wdata<=CMD_CLOSE; spi_start<=1; state<=ST_CLOSE_W; end
                ST_CLOSE_W: if(spi_done) state<=ST_CLOSE_CR_L;
                ST_CLOSE_CR_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_CLOSE_CR_W; end
                ST_CLOSE_CR_W: if(spi_done) begin if(spi_rdata==0) state<=ST_MR_L; else state<=ST_CLOSE_CR_L; end
                ST_MR_L: if(!spi_busy) begin spi_addr<=S0_MR; spi_ctrl<=S0REG_WR; spi_wdata<=8'h01; spi_start<=1; state<=ST_MR_W; end
                ST_MR_W: if(spi_done) state<=ST_PORT0_L;
                ST_PORT0_L: if(!spi_busy) begin spi_addr<=S0_PORT0; spi_ctrl<=S0REG_WR; spi_wdata<=8'h13; spi_start<=1; state<=ST_PORT0_W; end
                ST_PORT0_W: if(spi_done) state<=ST_PORT1_L;
                ST_PORT1_L: if(!spi_busy) begin spi_addr<=S0_PORT1; spi_ctrl<=S0REG_WR; spi_wdata<=8'hBC; spi_start<=1; state<=ST_PORT1_W; end
                ST_PORT1_W: if(spi_done) state<=ST_RXBUF_L;
                ST_RXBUF_L: if(!spi_busy) begin spi_addr<=S0_RXBUF; spi_ctrl<=S0REG_WR; spi_wdata<=8'h02; spi_start<=1; state<=ST_RXBUF_W; end
                ST_RXBUF_W: if(spi_done) state<=ST_TXBUF_L;
                ST_TXBUF_L: if(!spi_busy) begin spi_addr<=S0_TXBUF; spi_ctrl<=S0REG_WR; spi_wdata<=8'h02; spi_start<=1; state<=ST_TXBUF_W; end
                ST_TXBUF_W: if(spi_done) state<=ST_OPEN_L;
                ST_OPEN_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_WR; spi_wdata<=CMD_OPEN; spi_start<=1; state<=ST_OPEN_W; end
                ST_OPEN_W: if(spi_done) state<=ST_OPEN_CR_L;
                ST_OPEN_CR_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_OPEN_CR_W; end
                ST_OPEN_CR_W: if(spi_done) begin if(spi_rdata==0) state<=ST_INIT_SR_L; else state<=ST_OPEN_CR_L; end
                ST_INIT_SR_L: if(!spi_busy) begin spi_addr<=S0_SR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_INIT_SR_W; end
                ST_INIT_SR_W: if(spi_done) begin if(spi_rdata==SOCK_INIT) state<=ST_LISTEN_L; else if(spi_rdata==SOCK_CLOSED) state<=ST_CLOSE_L; else state<=ST_INIT_SR_L; end
                ST_LISTEN_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_WR; spi_wdata<=CMD_LISTEN; spi_start<=1; state<=ST_LISTEN_W; end
                ST_LISTEN_W: if(spi_done) state<=ST_LISTEN_CR_L;
                ST_LISTEN_CR_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_LISTEN_CR_W; end
                ST_LISTEN_CR_W: if(spi_done) begin if(spi_rdata==0) state<=ST_LISTEN_SR_L; else state<=ST_LISTEN_CR_L; end
                ST_LISTEN_SR_L: if(!spi_busy) begin spi_addr<=S0_SR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_LISTEN_SR_W; end
                ST_LISTEN_SR_W: if(spi_done) begin
                    if(spi_rdata==SOCK_LISTEN) begin socket_ready<=1; session_up<=0; wait_count<=0; state<=ST_WAIT_DELAY; end
                    else if(spi_rdata==SOCK_ESTABLISHED) begin socket_ready<=1; session_up<=1; wait_count<=0; state<=ST_RUN_DELAY; end
                    else if(spi_rdata==SOCK_CLOSED) state<=ST_CLOSE_L;
                    else state<=ST_LISTEN_SR_L;
                end

                ST_WAIT_DELAY: begin if(wait_count==POLL_WAIT_CYCLES-1) begin wait_count<=0; state<=ST_WAIT_SR_L; end else wait_count<=wait_count+1'b1; end
                ST_WAIT_SR_L: if(!spi_busy) begin spi_addr<=S0_SR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_WAIT_SR_W; end
                ST_WAIT_SR_W: if(spi_done) begin
                    if(spi_rdata==SOCK_ESTABLISHED) begin session_up<=1; wait_count<=0; state<=ST_RUN_DELAY; end
                    else if((spi_rdata==SOCK_LISTEN)||(spi_rdata==SOCK_SYNRECV)) state<=ST_WAIT_DELAY;
                    else if(spi_rdata==SOCK_CLOSED) state<=ST_CLOSE_L;
                    else state<=ST_WAIT_DELAY;
                end

                ST_RUN_DELAY: begin if(wait_count==POLL_WAIT_CYCLES-1) begin wait_count<=0; state<=ST_RUN_SR_L; end else wait_count<=wait_count+1'b1; end
                ST_RUN_SR_L: if(!spi_busy) begin spi_addr<=S0_SR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RUN_SR_W; end
                ST_RUN_SR_W: if(spi_done) begin
                    if(spi_rdata==SOCK_ESTABLISHED) begin
                        if(tx_pending) state<=ST_FSR_H_L;
                        else if(stream_rx_valid) state<=ST_RUN_DELAY;
                        else state<=ST_RSR_A_H_L;
                    end else if((spi_rdata==SOCK_CLOSE_WAIT)||(spi_rdata==SOCK_CLOSED)) begin
                        session_up<=0; socket_ready<=0; stream_rx_valid<=0; state<=ST_CLOSE_L;
                    end else state<=ST_RUN_DELAY;
                end

                ST_RSR_A_H_L: if(!spi_busy) begin spi_addr<=S0_RX_RSR0; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RSR_A_H_W; end
                ST_RSR_A_H_W: if(spi_done) begin rsr_a_hi<=spi_rdata; state<=ST_RSR_A_L_L; end
                ST_RSR_A_L_L: if(!spi_busy) begin spi_addr<=S0_RX_RSR1; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RSR_A_L_W; end
                ST_RSR_A_L_W: if(spi_done) begin rsr_a_lo<=spi_rdata; state<=ST_RSR_B_H_L; end
                ST_RSR_B_H_L: if(!spi_busy) begin spi_addr<=S0_RX_RSR0; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RSR_B_H_W; end
                ST_RSR_B_H_W: if(spi_done) begin rsr_b_hi<=spi_rdata; state<=ST_RSR_B_L_L; end
                ST_RSR_B_L_L: if(!spi_busy) begin spi_addr<=S0_RX_RSR1; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RSR_B_L_W; end
                ST_RSR_B_L_W: if(spi_done) begin rsr_b_lo<=spi_rdata; state<=ST_RSR_CHECK; end
                ST_RSR_CHECK: begin
                    if({rsr_a_hi,rsr_a_lo}!={rsr_b_hi,rsr_b_lo}) state<=ST_RSR_A_H_L;
                    else if({rsr_b_hi,rsr_b_lo}==16'd0) state<=ST_RUN_DELAY;
                    else state<=ST_RXRD_H_L;
                end
                ST_RXRD_H_L: if(!spi_busy) begin spi_addr<=S0_RX_RD0; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RXRD_H_W; end
                ST_RXRD_H_W: if(spi_done) begin rx_rd_hi<=spi_rdata; state<=ST_RXRD_L_L; end
                ST_RXRD_L_L: if(!spi_busy) begin spi_addr<=S0_RX_RD1; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RXRD_L_W; end
                ST_RXRD_L_W: if(spi_done) begin
                    rx_cursor <= {rx_rd_hi,spi_rdata};
                    if ({rsr_b_hi,rsr_b_lo} > MAX_RX_BURST)
                        rx_burst_remaining <= MAX_RX_BURST;
                    else
                        rx_burst_remaining <= {1'b0,rsr_b_lo};
                    state <= ST_RXBYTE_L;
                end
                ST_RXBYTE_L: if(!spi_busy) begin spi_addr<=rx_cursor; spi_ctrl<=S0RX_RD; spi_wdata<=0; spi_start<=1; state<=ST_RXBYTE_W; end
                ST_RXBYTE_W: if(spi_done) begin stream_rx_data<=spi_rdata; stream_rx_valid<=1; state<=ST_RX_WAIT; end
                ST_RX_WAIT: begin
                    if(stream_rx_valid && stream_rx_ready) begin
                        stream_rx_valid <= 0;
                        rx_cursor <= rx_cursor + 1'b1;
                        if (rx_burst_remaining <= 9'd1) begin
                            rx_burst_remaining <= 9'd0;
                            state <= ST_RXCOM_H_L;
                        end else begin
                            rx_burst_remaining <= rx_burst_remaining - 1'b1;
                            state <= ST_RXBYTE_L;
                        end
                    end
                end
                ST_RXCOM_H_L: if(!spi_busy) begin spi_addr<=S0_RX_RD0; spi_ctrl<=S0REG_WR; spi_wdata<=(rx_cursor[15:8]); spi_start<=1; state<=ST_RXCOM_H_W; end
                ST_RXCOM_H_W: if(spi_done) state<=ST_RXCOM_L_L;
                ST_RXCOM_L_L: if(!spi_busy) begin spi_addr<=S0_RX_RD1; spi_ctrl<=S0REG_WR; spi_wdata<=rx_cursor[7:0]; spi_start<=1; state<=ST_RXCOM_L_W; end
                ST_RXCOM_L_W: if(spi_done) state<=ST_RECV_L;
                ST_RECV_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_WR; spi_wdata<=CMD_RECV; spi_start<=1; state<=ST_RECV_W; end
                ST_RECV_W: if(spi_done) state<=ST_RECV_CR_L;
                ST_RECV_CR_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_RECV_CR_W; end
                ST_RECV_CR_W: if(spi_done) begin
                    if(spi_rdata==0) begin
                        wait_count <= 0;
                        state <= ST_RUN_SR_L;
                    end else begin
                        state <= ST_RECV_CR_L;
                    end
                end

                ST_FSR_H_L: if(!spi_busy) begin spi_addr<=S0_TX_FSR0; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_FSR_H_W; end
                ST_FSR_H_W: if(spi_done) begin fsr_hi<=spi_rdata; state<=ST_FSR_L_L; end
                ST_FSR_L_L: if(!spi_busy) begin spi_addr<=S0_TX_FSR1; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_FSR_L_W; end
                ST_FSR_L_W: if(spi_done) begin fsr_lo<=spi_rdata; state<=ST_FSR_CHECK; end
                ST_FSR_CHECK: begin if({fsr_hi,fsr_lo}>={7'd0,tx_collect_len}) state<=ST_TXWR_H_L; else state<=ST_RUN_DELAY; end
                ST_TXWR_H_L: if(!spi_busy) begin spi_addr<=S0_TX_WR0; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_TXWR_H_W; end
                ST_TXWR_H_W: if(spi_done) begin tx_wr_hi<=spi_rdata; state<=ST_TXWR_L_L; end
                ST_TXWR_L_L: if(!spi_busy) begin spi_addr<=S0_TX_WR1; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_TXWR_L_W; end
                ST_TXWR_L_W: if(spi_done) begin tx_wr<={tx_wr_hi,spi_rdata}; tx_wr_new<={tx_wr_hi,spi_rdata}+tx_collect_len; tx_index<=0; state<=ST_TXDATA_L; end
                ST_TXDATA_L: if(!spi_busy) begin spi_addr<=tx_wr+tx_index; spi_ctrl<=S0TX_WR; spi_wdata<=tx_buffer[tx_index]; spi_start<=1; state<=ST_TXDATA_W; end
                ST_TXDATA_W: if(spi_done) state<=ST_TXDATA_NEXT;
                ST_TXDATA_NEXT: begin if((tx_index+1'b1)>=tx_collect_len) state<=ST_TXNEW_H_L; else begin tx_index<=tx_index+1'b1; state<=ST_TXDATA_L; end end
                ST_TXNEW_H_L: if(!spi_busy) begin spi_addr<=S0_TX_WR0; spi_ctrl<=S0REG_WR; spi_wdata<=tx_wr_new[15:8]; spi_start<=1; state<=ST_TXNEW_H_W; end
                ST_TXNEW_H_W: if(spi_done) state<=ST_TXNEW_L_L;
                ST_TXNEW_L_L: if(!spi_busy) begin spi_addr<=S0_TX_WR1; spi_ctrl<=S0REG_WR; spi_wdata<=tx_wr_new[7:0]; spi_start<=1; state<=ST_TXNEW_L_W; end
                ST_TXNEW_L_W: if(spi_done) state<=ST_CLRIR_L;
                ST_CLRIR_L: if(!spi_busy) begin spi_addr<=S0_IR; spi_ctrl<=S0REG_WR; spi_wdata<=8'h18; spi_start<=1; state<=ST_CLRIR_W; end
                ST_CLRIR_W: if(spi_done) state<=ST_SEND_L;
                ST_SEND_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_WR; spi_wdata<=CMD_SEND; spi_start<=1; state<=ST_SEND_W; end
                ST_SEND_W: if(spi_done) state<=ST_SEND_CR_L;
                ST_SEND_CR_L: if(!spi_busy) begin spi_addr<=S0_CR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_SEND_CR_W; end
                ST_SEND_CR_W: if(spi_done) begin if(spi_rdata==0) begin wait_count<=0; state<=ST_SEND_WAIT; end else state<=ST_SEND_CR_L; end
                ST_SEND_WAIT: begin if(wait_count==POLL_WAIT_CYCLES-1) begin wait_count<=0; state<=ST_SEND_IR_L; end else wait_count<=wait_count+1'b1; end
                ST_SEND_IR_L: if(!spi_busy) begin spi_addr<=S0_IR; spi_ctrl<=S0REG_RD; spi_wdata<=0; spi_start<=1; state<=ST_SEND_IR_W; end
                ST_SEND_IR_W: if(spi_done) begin send_ir<=spi_rdata; state<=ST_SEND_IR_CHECK; end
                ST_SEND_IR_CHECK: begin if(send_ir & SN_IR_SENDOK) state<=ST_SENDOK_L; else if(send_ir & SN_IR_TIMEOUT) state<=ST_TIMEOUT_L; else state<=ST_SEND_WAIT; end
                ST_SENDOK_L: if(!spi_busy) begin spi_addr<=S0_IR; spi_ctrl<=S0REG_WR; spi_wdata<=SN_IR_SENDOK; spi_start<=1; state<=ST_SENDOK_W; end
                ST_SENDOK_W: if(spi_done) begin tx_pending<=0; tx_collect_len<=0; wait_count<=0; state<=ST_RUN_DELAY; end
                ST_TIMEOUT_L: if(!spi_busy) begin spi_addr<=S0_IR; spi_ctrl<=S0REG_WR; spi_wdata<=SN_IR_TIMEOUT; spi_start<=1; state<=ST_TIMEOUT_W; end
                ST_TIMEOUT_W: if(spi_done) begin session_up<=0; socket_ready<=0; tx_pending<=0; tx_collect_len<=0; state<=ST_CLOSE_L; end

                default: state<=ST_RESET_LOW;
            endcase
        end
    end
endmodule

`default_nettype wire
