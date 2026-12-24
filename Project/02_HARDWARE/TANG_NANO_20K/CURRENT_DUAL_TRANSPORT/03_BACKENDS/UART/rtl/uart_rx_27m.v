`timescale 1ns/1ps
`default_nettype none

// Minimal 8-N-1 UART receiver for Tang Nano 20K onboard BL616 bridge.
// Matches uart_tx_27m.v: 27 MHz / 234 = 115384.6 baud (+0.16%).
module uart_rx_27m #(
    parameter integer CLKS_PER_BIT = 234
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,
    output reg  [7:0] data,
    output reg        valid
);
    localparam [2:0]
        RX_IDLE  = 3'd0,
        RX_START = 3'd1,
        RX_DATA  = 3'd2,
        RX_STOP  = 3'd3;

    reg rx_meta, rx_sync;
    reg [2:0] state;
    reg [15:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] shift_reg;

    always @(posedge clk) begin
        if (rst) begin
            rx_meta <= 1'b1;
            rx_sync <= 1'b1;
        end else begin
            rx_meta <= rx;
            rx_sync <= rx_meta;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            state     <= RX_IDLE;
            clk_count <= 16'd0;
            bit_index <= 3'd0;
            shift_reg <= 8'h00;
            data      <= 8'h00;
            valid     <= 1'b0;
        end else begin
            valid <= 1'b0;
            case (state)
                RX_IDLE: begin
                    clk_count <= 16'd0;
                    bit_index <= 3'd0;
                    if (!rx_sync)
                        state <= RX_START;
                end
                RX_START: begin
                    if (clk_count == (CLKS_PER_BIT/2)-1) begin
                        clk_count <= 16'd0;
                        if (!rx_sync)
                            state <= RX_DATA;
                        else
                            state <= RX_IDLE;
                    end else begin
                        clk_count <= clk_count + 16'd1;
                    end
                end
                RX_DATA: begin
                    if (clk_count == CLKS_PER_BIT-1) begin
                        clk_count <= 16'd0;
                        shift_reg[bit_index] <= rx_sync;
                        if (bit_index == 3'd7) begin
                            bit_index <= 3'd0;
                            state <= RX_STOP;
                        end else begin
                            bit_index <= bit_index + 3'd1;
                        end
                    end else begin
                        clk_count <= clk_count + 16'd1;
                    end
                end
                RX_STOP: begin
                    if (clk_count == CLKS_PER_BIT-1) begin
                        clk_count <= 16'd0;
                        if (rx_sync) begin
                            data  <= shift_reg;
                            valid <= 1'b1;
                        end
                        state <= RX_IDLE;
                    end else begin
                        clk_count <= clk_count + 16'd1;
                    end
                end
                default: state <= RX_IDLE;
            endcase
        end
    end
endmodule

`default_nettype wire
