`timescale 1ns/1ps
`default_nettype none

// Minimal 8-N-1 UART transmitter for Tang Nano 20K onboard BL616 bridge.
// 27 MHz / 234 = 115384.6 baud (+0.16% from 115200).
module uart_tx_27m #(
    parameter integer CLKS_PER_BIT = 234
)(
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] data,
    input  wire       valid,
    output wire       ready,
    output reg        tx
);
    reg        busy = 1'b0;
    reg [15:0] clk_count = 16'd0;
    reg [3:0]  bit_index = 4'd0;
    reg [9:0]  frame = 10'h3FF;

    assign ready = !busy;

    always @(posedge clk) begin
        if (rst) begin
            busy      <= 1'b0;
            clk_count <= 16'd0;
            bit_index <= 4'd0;
            frame     <= 10'h3FF;
            tx        <= 1'b1;
        end else begin
            if (!busy) begin
                tx <= 1'b1;
                if (valid) begin
                    frame     <= {1'b1, data, 1'b0};
                    busy      <= 1'b1;
                    clk_count <= 16'd0;
                    bit_index <= 4'd0;
                    tx        <= 1'b0;
                end
            end else if (clk_count == CLKS_PER_BIT-1) begin
                clk_count <= 16'd0;
                if (bit_index == 4'd9) begin
                    busy      <= 1'b0;
                    bit_index <= 4'd0;
                    tx        <= 1'b1;
                end else begin
                    bit_index <= bit_index + 4'd1;
                    tx        <= frame[bit_index + 4'd1];
                end
            end else begin
                clk_count <= clk_count + 16'd1;
            end
        end
    end
endmodule

`default_nettype wire
