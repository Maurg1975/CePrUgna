`timescale 1ns/1ps
`default_nettype none

// Single-byte W5500 SPI transaction engine.
// Frame: 16-bit address + 8-bit control + 8-bit data/dummy.
// SPI mode 0, VDM. 27 MHz input clock, ~843.75 kHz SPI clock.
module w5500_spi_byte #(
    parameter integer HALF_DIV = 16
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        start,
    input  wire [15:0] addr,
    input  wire [7:0]  ctrl,
    input  wire [7:0]  tx_data,
    input  wire        miso,
    output reg         sclk = 1'b0,
    output reg         mosi = 1'b0,
    output reg         scs_n = 1'b1,
    output reg         busy = 1'b0,
    output reg         done = 1'b0,
    output reg  [7:0]  rx_data = 8'h00
);
    reg [31:0] sh_tx = 32'd0;
    reg [31:0] sh_rx = 32'd0;
    reg [5:0]  bit_index = 6'd0;
    reg [7:0]  div_count = 8'd0;

    always @(posedge clk) begin
        if (rst) begin
            sclk      <= 1'b0;
            mosi      <= 1'b0;
            scs_n     <= 1'b1;
            busy      <= 1'b0;
            done      <= 1'b0;
            rx_data   <= 8'h00;
            sh_tx     <= 32'd0;
            sh_rx     <= 32'd0;
            bit_index <= 6'd0;
            div_count <= 8'd0;
        end else begin
            done <= 1'b0;

            if (!busy) begin
                sclk <= 1'b0;
                scs_n <= 1'b1;
                if (start) begin
                    sh_tx     <= {addr, ctrl, tx_data};
                    sh_rx     <= 32'd0;
                    bit_index <= 6'd0;
                    div_count <= 8'd0;
                    mosi      <= addr[15];
                    scs_n     <= 1'b0;
                    busy      <= 1'b1;
                end
            end else begin
                if (div_count == HALF_DIV-1) begin
                    div_count <= 8'd0;
                    if (!sclk) begin
                        // Mode 0: sample MISO on rising edge.
                        sclk  <= 1'b1;
                        sh_rx <= {sh_rx[30:0], miso};
                    end else begin
                        // Advance MOSI on falling edge.
                        sclk <= 1'b0;
                        if (bit_index == 6'd31) begin
                            scs_n   <= 1'b1;
                            mosi    <= 1'b0;
                            busy    <= 1'b0;
                            rx_data <= sh_rx[7:0];
                            done    <= 1'b1;
                        end else begin
                            bit_index <= bit_index + 1'b1;
                            sh_tx     <= {sh_tx[30:0], 1'b0};
                            mosi      <= sh_tx[30];
                        end
                    end
                end else begin
                    div_count <= div_count + 1'b1;
                end
            end
        end
    end
endmodule

`default_nettype wire
